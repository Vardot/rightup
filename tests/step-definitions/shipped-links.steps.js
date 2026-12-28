'use strict';

// The buttons and links in the recipe's own pages, patterns and menus lead somewhere.

const assert = require('assert');
const fs = require('fs');
const path = require('path');
const { Then } = require('@cucumber/cucumber');

const root = path.join(__dirname, '..', '..');
const read = (file) => fs.readFileSync(path.join(root, file), 'utf8');
const shipped = ['config', 'content'].flatMap((dir) => fs.readdirSync(path.join(root, dir), { recursive: true })
  .filter((file) => file.endsWith('.yml') && !path.basename(file).startsWith('canvas.component.'))
  .map((file) => path.join(dir, file)));

/**
 * Assert every Button in the shipped pages and patterns has an address, and no
 * menu link goes to "#": both do nothing when a visitor clicks them.
 *
 * Example #1: Then every button the recipe ships should have an address
 */
Then(/^every button the recipe ships should have an address$/, function () {
  const dead = [];
  for (const file of shipped) {
    const text = read(file);
    for (const instance of text.split(/component_id: /).slice(1)) {
      if (/^\S+\.button\s/.test(instance) && !/^\s+href:/m.test(instance)) {
        dead.push(`${file}: the button ${(instance.match(/label: (.+)/) || [])[1]}`);
      }
    }
    if (/uri: ['"]?internal:#/.test(text)) dead.push(`${file}: a link to "#"`);
  }
  assert.deepStrictEqual(dead, [], `These do nothing when a visitor clicks them:\n${dead.join('\n')}`);
});

/**
 * Assert every internal link in the shipped pages, patterns and menus opens.
 *
 * Example #1: Then every internal link the recipe ships should open
 */
Then(/^every internal link the recipe ships should open$/, { timeout: 300000 }, async function () {
  const links = new Map();
  for (const file of shipped) {
    for (const [, link] of read(file).matchAll(/(?:href=\\?"|(?:uri|button_url): ['"]?(?:internal:)?)(\/[^"'\s#?\\]*)/g)) links.set(link, file);
  }
  assert.ok(links.size, 'No internal link found in the config and content folders.');
  const broken = [];
  for (const [link, file] of links) {
    const response = await this.page.request.get(this.launchUrl.replace(/\/$/, '') + link, { failOnStatusCode: false });
    if (!response.ok()) broken.push(`${link} answers ${response.status()}: ${file}`);
  }
  assert.deepStrictEqual(broken, [], `These links do not open:\n${broken.join('\n')}`);
});
