'use strict';

// A listing with a pager shows every item on one page only.

const assert = require('assert');
const { Then } = require('@cucumber/cucumber');

/**
 * Walk through all pages of a listing and check that no item is on two of them.
 *
 * Items without a fixed order move between the pages: some are listed twice,
 * and others cannot be found on any page.
 *
 * Example #1: Then no "main .view-blog .card a" link should be on two pages of "/blog"
 * Example #2: Then no "main .view-search h3 a" link should be on two pages of "/search?keywords=the"
 */
Then(/^no "([^"]*)" link should be on two pages of "([^"]*)"$/, { timeout: 180000 }, async function (selector, listing) {
  const pageOf = new Map();
  const twice = [];
  let number = 1;
  for (; number <= 30; number += 1) {
    const address = `${this.launchUrl.replace(/\/$/, '')}${listing}${listing.includes('?') ? '&' : '?'}page=${number - 1}`;
    await this.page.goto(address, { waitUntil: 'domcontentloaded' });
    const links = await this.page.locator(selector).evaluateAll((found) => [...new Set(found.map((link) => link.getAttribute('href')))]);
    assert.ok(links.length, `No "${selector}" link on ${address}.`);
    for (const link of links) {
      if (pageOf.has(link)) twice.push(`${link} is on the pages ${pageOf.get(link)} and ${number}`);
      else pageOf.set(link, number);
    }
    if (!(await this.page.locator('main a[rel="next"]').count())) break;
  }
  assert.ok(number > 1, `"${listing}" has one page only, so there is nothing to compare.`);
  assert.deepStrictEqual(twice, [], `These items are listed twice:\n${twice.join('\n')}`);
});
