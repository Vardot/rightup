# Changelog

All notable changes to The Rightup recipe are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.0.19] - 2027-01-02
### Fixed
- The search page says what to do when no keyword is given, and the date filter starts with "Any time"
  ([#3639453](https://git.drupalcode.org/project/rightup/-/work_items/3639453)).
- Add descriptions and pictures for sharing to the main pages
  ([#3639454](https://git.drupalcode.org/project/rightup/-/work_items/3639454)).
- Fix remote audio in episodes, stories that were listed twice, and the search for new content and main
  pages
  ([#3639455](https://git.drupalcode.org/project/rightup/-/work_items/3639455)).
- Fix the newsletter field that left the screen with large text
  ([#3639456](https://git.drupalcode.org/project/rightup/-/work_items/3639456)).
- The author of a story links to the author page, the footer shows the current year, and a Site Admin may
  edit the brand kit
  ([#3639457](https://git.drupalcode.org/project/rightup/-/work_items/3639457)).

### Changed
- Require the newest releases of the Varbase recipes and the theme.

## [1.0.18] - 2027-01-01
### Fixed
- Follow the approved design on all pages, in the header, the footer and the brand kit. Existing sites keep
  their pages
  ([#3639451](https://git.drupalcode.org/project/rightup/-/work_items/3639451)).
- Accessibility: a clear focus ring on links and buttons, a hero slider that waits for the visitor, and
  names for links and rows of cards
  ([#3639264](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639264)).
- The text on the advertisement banner can be read
  ([#3639450](https://git.drupalcode.org/project/rightup/-/work_items/3639450)).

### Changed
- Require Vartheme BS5 Rightup 1.0.21.

## [1.0.17] - 2026-12-30
### Added
- Support languages that are written from right to left, such as Arabic and Hebrew, in every component
  ([#3639259](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639259)).
- CTA: set the size of the button, and open its link in a new tab
  ([#3639260](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639260)).

### Fixed
- Show the errors of a form at its fields only, and every message below the header. Before, a large list of
  all errors stood above the header
  ([#3639262](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639262)).
- Keep the email field of the newsletter form as high as its button on phones, and when it shows an error
  ([#3639449](https://git.drupalcode.org/project/rightup/-/work_items/3639449)).
- Show other stories in every list of the homepage after the page is published in Drupal Canvas. Before, the
  lists repeated the same stories
  ([#3639446](https://git.drupalcode.org/project/rightup/-/work_items/3639446)).
- Lay out the search results of Utility pages and podcasts. Before, a page showed its whole text, and a
  podcast only its name
  ([#3639447](https://git.drupalcode.org/project/rightup/-/work_items/3639447)).
- Follow the components of Vartheme BS5 Rightup, so a new site has one version of each component
  ([#3639445](https://git.drupalcode.org/project/rightup/-/work_items/3639445)).
- CTA: the text and the address of the button are empty by default. They were "bg-none"
  ([#3639260](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639260)).
- Field Tags: print the label as its heading, and put the utility classes on the wrapper
  ([#3639260](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639260)).
- Show the icons on the password page. On a development site, the page stopped with an error
  ([#3639260](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639260)).
- Card Hero: print the content of the slots "Actions" and "Card media". Before, a component that was dropped
  into them did not show
  ([#3627373](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3627373)).

### Changed
- Require Vartheme BS5 Rightup 1.0.20.

## [1.0.16] - 2026-12-29
### Fixed
- Give the patterns and the articles their own text and working links
  ([#3636084](https://git.drupalcode.org/project/rightup/-/work_items/3636084)).
- Require the category of a news post and the number of an episode. Without them, visitors saw an error on
  the page and on the front page
  ([#3639443](https://git.drupalcode.org/project/rightup/-/work_items/3639443)).
- Give Utility pages a title, and name the author in the browser title of an author page
  ([#3639443](https://git.drupalcode.org/project/rightup/-/work_items/3639443)).
- Follow the design on articles: the lists beside and below, the name under a quote, the share icons, and
  the space above the footer
  ([#3639443](https://git.drupalcode.org/project/rightup/-/work_items/3639443)).
- Make the patterns copies of the header, the footer, the cards and the banner of the site
  ([#3639443](https://git.drupalcode.org/project/rightup/-/work_items/3639443)).
- Keep one order in the search results. Before, some results showed twice, and others never
  ([#3639443](https://git.drupalcode.org/project/rightup/-/work_items/3639443)).
- Show the title of every page: error pages, web forms, tag pages, listings and profiles had none
  ([#3639256](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639256)).
- Repair display faults on phones: the text on hero slides, featured and overlay cards, the checkboxes of
  web forms, and the side spacing of sections
  ([#3639256](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639256)).
- Keep one tab open, and show the sample tabs in the editor only
  ([#3639257](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639257)).
- A change to the header, the footer or another layout can be published right after the installation.
  Before, it was refused until the caches had been rebuilt
  ([#3639613](https://git.drupalcode.org/project/varbase_components/-/work_items/3639613)).
- Empty the caches at the very end of an installation. Before, a visit in its last seconds could leave the
  new site with the layouts of that moment until the caches were rebuilt
  ([#3638959](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638959)).
- The status report of a new site no longer calls its layouts invalid when cron ran during the installation
  ([#3638962](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638962)).
- The search of a new site finds the text of lists also when cron ran during the installation
  ([#3638963](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638963)).
- Give the search index and the cron an empty session after a response. Publishing a page with a listing or
  a form no longer logs errors, and the search index gets the whole text of the page
  ([#3638961](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638961)).
- Give new sites the fallback text format of Drupal. Before, a text that was saved without a format was not
  printed, and the log got an alert
  ([#3629533](https://git.drupalcode.org/project/varbase_editor_base/-/work_items/3629533)).
- Load an image as soon as its edge shows, like the next card of a slider. Before, the edge stayed empty
  ([#3639155](https://git.drupalcode.org/project/drimage_improved/-/work_items/3639155)).
- Show an image with a fixed aspect ratio, like in a list of podcast episodes, on a development site.
  Before, an error stood in its place
  ([#3639157](https://git.drupalcode.org/project/drimage_improved/-/work_items/3639157)).
- Give new sites the date formats of the formatter "Smart Date". Before, a page that printed a date in this
  format showed an error
  ([#3634045](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634045)).
- Call the link to the Drupal CMS documentation "Documentation". Before, the administration menu had two
  entries called "Help"
  ([#3634043](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634043)).
- Show the text of a hero slide in full on phones, and let the image fill the slide. The button was cut off
  on a small screen
  ([#3639255](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639255)).
### Changed
- Test the template on Drupal CMS as it is released, without any patches
  ([#3639444](https://git.drupalcode.org/project/rightup/-/work_items/3639444)).
- Require Varbase Admin Base 1.0.11, Varbase Content Base 1.0.10, Varbase Editor Base 1.0.4 and Vartheme
  BS5 Rightup 1.0.19.

## [1.0.15] - 2026-12-28
### Fixed
- A visit during the installation no longer leaves the new site on an HTTP 500 until the caches are rebuilt:
  Varbase Recipes 1.0.4 clears the caches at the end
  ([#3622687](https://git.drupalcode.org/project/rightup/-/work_items/3622687), [#3638954](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638954)).
- A visit during the installation no longer leaves the search and the sitemap empty for three hours:
  Varbase Recipes 1.0.5 makes the first visit after the installation run cron
  ([#3638958](https://git.drupalcode.org/project/varbase_recipes/-/work_items/3638958)).
- A new site on Drupal CMS no longer shows errors in the status report: supported ImageMagick, Sophron and
  CKEditor Media Resize releases, and the session cookie lifetime that Persistent Login needs
  ([#3636078](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636078), [#3634041](https://git.drupalcode.org/project/varbase_admin_base/-/work_items/3634041)).
- Images show on a server without ImageMagick ([#3636075](https://git.drupalcode.org/project/varbase_performance_base/-/work_items/3636075)).
- The reason of a form error shows under the field again ([#3639253](https://git.drupalcode.org/project/vartheme_bs5_rightup/-/work_items/3639253)).
- The Drupal CMS installer shows the site template as "The Rightup" ([#3639441](https://git.drupalcode.org/project/rightup/-/work_items/3639441)).
### Changed
- Remove the manual session cookie step from the README ([#3639439](https://git.drupalcode.org/project/rightup/-/work_items/3639439)).
- Require Varbase Admin Base 1.0.10, Varbase Performance Base 1.0.3 and Vartheme BS5 Rightup 1.0.16.

## [1.0.14] - 2026-12-13
### Fixed
- Install fails with Editoria11y 3 (`drupal_cms_accessibility_tools` 2.3.0): drop the Canvas
  components for Editoria11y 2's dashboard views, make their config actions optional, hide
  Editoria11y 3's dashboard blocks from the Canvas library the same way, and lift the `~2.2.0`
  hold on `drupal/drupal_cms_accessibility_tools` back to `^2`
  ([#3639436](https://git.drupalcode.org/project/rightup/-/work_items/3639436)).

### Changed
- Document installing on Drupal CMS and the Persistent Login session setting ([#3639435](https://git.drupalcode.org/project/rightup/-/work_items/3639435)).
- Drop the `drupal:recipe-unpack` post-update script from the Drupal CMS test site in CI ([#3639433](https://git.drupalcode.org/project/rightup/-/work_items/3639433)).
- Require Rightup Theme - Bootstrap 5 1.0.15, which loads jQuery before the Better Exposed Filters auto-submit script on Drupal 11.5.

## [1.0.13] - 2026-12-09
### Fixed
- Publishing the Home page and other pages in Canvas fails with "Items per block must be a number" ([#3639431](https://git.drupalcode.org/project/rightup/-/work_items/3639431)).

### Changed
- Require Vartheme BS5 Rightup 1.0.14, which requires Drupal Canvas 1.14 or later.

## [1.0.12] - 2026-11-26
### Fixed
- Install fails on Drupal 11.5: the Navigation Shortcuts Canvas component needs the removed navigation_shortcuts block ([#3639429](https://git.drupalcode.org/project/rightup/-/work_items/3639429)).

## [1.0.11] - 2026-11-25
### Changed
- Use caret constraints with ^11.4 || ^12.0 to allow Drupal 11.5 and Drupal 12 in The Rightup
  ([#3639428](https://git.drupalcode.org/project/rightup/-/work_items/3639428)).

## [1.0.10] - 2026-11-24
### Added
- A Drupal Canvas brand kit that restyles the whole site: its colours are the Bootstrap 5.3 colour
  variables at the theme's values, global CSS derives tints, button states and utilities from
  them, and content editors and content admins get the "administer brand kit" permission
  (#3638673).
### Fixed
- Move the Privacy Notice page from `/privacy-notice` to `/privacy-policy`, where the contact
  form consent link points, repoint the footer link, and add a draft-for-demo warning that tells
  editors to replace it with the site's own privacy statement before launch (#3639419).
- Fresh installs no longer report invalid items under Canvas data health. Each component in the
  shipped patterns has a label (Canvas 1.13 rejects `label: null`), and the recipe no longer ships
  the Navbar Component config, which Canvas disables (the theme's Navbar has an empty value in its
  Placement options) and so could never bring up to date (#3639420).
- Canvas data health no longer reports the Hero Slide component as invalid on a fresh install. The
  recipe stops shipping its Component config, whose default text had been edited without a new
  version, so Canvas builds it from the theme (#3639425).
- The Image Cards, Hero Slider, Media Banner Intro and Feature Highlight patterns show The Rightup's
  own demo images on every install. They reference the images by UUID instead of by numeric ID,
  which pointed at audio items on an installed site. Feature Cards and Text with Cards no longer
  carry icons that do not exist in The Rightup (#3639423).
- Visitors no longer see an account page for every user. `/user/N` answers 404 to visitors, as
  `/author/N` does for an account with no published article; article bylines keep showing the
  author's name (#3639424).
- Move the Terms of Use page from `/terms-of-use` to `/terms-and-conditions`, where the contact
  form consent link points, repoint the footer link, and add the same draft-for-demo warning.
  The link opened "Page not found" (#3639422).

### Changed
- The CI pipeline runs on PHP 8.5, the default PHP version for The Rightup (#3638910).

## [1.0.9] - 2026-11-14
### Fixed
- The home page is found when the site's default language is not English (#3636517).
- The contact form confirms inline, in place of the form, so submitting it no longer shows an
  error (#3636517).
- Installing in a language other than English no longer stops with "is not a version that exists
  on component config entity": the recipe keeps the English version of each block component it
  pins, beside the one Canvas made in the install language (#3636517).

### Changed
- HTML emails use The Rightup theme's PNG email logo (`logo-email.png`) instead of the SVG site
  logo, which many email clients do not show. Needs Vartheme BS5 Rightup 1.0.9 or later
  (#3637905).
- The test tooling requires Node.js 24 or later and Yarn 4.18.1, and the CI Node jobs run on
  `node:24` (#3635695).

## [1.0.8] - 2026-11-01
### Changed
- Requires Drupal CMS Search 2.2.7 or later. The recipe no longer disables the Search view's page
  display, and no longer adds a Canvas component for its exposed form (#3633832).
- Drupal CMS telemetry is off in CI, and the README says how to keep it off on your own install
  (#3633832).

### Documentation
- How to add Varbase AI without a Blog content type. Varbase AI Taxonomy Tagging tags Page by
  default, so Varbase AI Base needs no input (#3633120).

## [1.0.7] - 2026-10-21
### Changed
- The search page follows the design: Category tabs above the results (All, then the four
  categories with the most results) beside the Category list in the rail. Both show the same
  choice, and a tab keeps the other filters, the keywords and the sort. A Sort by control
  (Relevance or Newest) sits beside the keyword box, the page gets its breadcrumb, and the search
  page scenarios join the functional testing suite (#3631973).

## [1.0.6] - 2026-10-19
### Added
- The search Category facet shows its first 8 items, with Show more and Show less (#3631173).

### Fixes
- The footer Copy link works again on Drupal core 11.4.10, which strips `hx-*` attributes
  from menu links. The link carries a `copy-link` class and the theme adds the HTMX click handler.
  Needs Vartheme BS5 Rightup with #3631079 (#3631078).
- Searching for a podcast episode no longer throws a LogicException: the search result chip
  shows the episode's podcast instead of a tag the episodes do not have (#3631049).

## [1.0.5] - 2026-10-11
### Changed
- Remove the temporary CI-only `enshrined/svg-sanitize` alias. `drupal/svg_image` 3.2.5 allows
  svg-sanitize 1.0, so installs no longer need the alias (#3629801).

## [1.0.4] - 2026-10-09
### Fixes
- Stop requiring the `drupal_cms_admin_ui`, `drupal_cms_media` and `drupal_cms_privacy_basic`
  recipes, which Drupal CMS 2.2 removed, so The Rightup installs on Drupal CMS 2.2.3 and later.
  Editors land on the Varbase welcome dashboard from Varbase Admin Base (#3629384).

### Changed
- Cover the Varbase welcome dashboard in the functional testing suite (#3629384).

## [1.0.3] - 2026-10-04
### Changed
- Requires Vartheme BS5 Rightup 1.0.4.
- The Live feed and Search views follow the interface language (#3628100).

### Fixes
- The home page and the Canvas editor no longer fail with an OutOfRangeException: the content
  templates reference only component versions the recipe ships, and a functional test checks it
  (#3628401).
- The news article banner matches the design: the author name and the Share links sit on one
  row between two hairlines, the left column fills the height of the image, the image's title
  shows as a caption 24px under it, and the summary, caption and date use the design's sizes
  and colors, with the caption kept at an accessible contrast (#3628418). Needs Vartheme BS5
  Rightup 1.0.4 for the Byline options.
- Search result titles are h2, so the heading outline does not skip a level (#3628151).
- The contact form submits without Ajax (#3628155).
- The podcast episode functional test compares the platform names without the new-tab hint
  (#3628386).

## [1.0.2] - 2026-10-03
### Changed
- Requires Vartheme BS5 Rightup 1.0.3.
- The home page and the six category pages list news, podcasts and episodes from the
  `rightup_news` view instead of static cards. Each Canvas placement sets its category,
  offset and count, and three queues (Top stories, Featured, Editors' picks) decide what
  leads. 22 new demo articles fill the smaller categories (#3627824). Needs Vartheme BS5
  Rightup with #3627823.
- All news lists newest first; sticky stories feed the Editors' picks fallback instead
  (#3627824).
- Varbase Blog Base is no longer required or applied (#3627803).

## [1.0.1] - 2026-10-03
### Changed
- Requires Varbase Podcasts Base 2.0.0, where a Podcast is a show with episodes (#3622954,
  #3627732), and Vartheme BS5 Rightup 1.0.2.
- The Podcasts page, the show pages and the episode pages follow the design and list real
  content: six shows and 67 episodes, each with its own recording and transcript (#3627507).
- The Live Feed lists news and podcast episodes, and its queue accepts episodes (#3627507).
- Functional tests cover the podcasts section, and the slowest CI jobs are split (#3627507).

### Fixes
- The header Newsletter button test was in no CI job; it runs now (#3627507).
- The product is named "The Rightup" everywhere the recipe shows it (#3627380).

## [1.0.0] - 2026-09-24
### Changed
- Requires Vartheme BS5 Rightup 1.0.0.
- Requires Varbase Canvas Base (#3625669).
- The header menu panel lists the site menus (#3625604).
- varbase-e2e 2.0.7, with a stricter accessibility gate (#3625545).

### Fixes
- Heading levels no longer skip from h1 to h3 on four Canvas pages (#3625581).
- The News listing has an h1 (#3625582).

## [1.0.0-rc1] - 2026-09-23
### Changed
- Requires Vartheme BS5 Rightup 1.0.0-rc1, which stops the hero slider starting inside the Canvas
  editor preview and fixes the icon toggle, exposed filter labels and menu landmarks for assistive
  technology.

## [1.0.0-beta1] - 2026-09-23
### Added
- The article and podcast pages ship as Canvas page templates, and the subscribe form is built to
  the design, so a fresh install renders both to the design instead of a bare layout (#3625202).

### Fixed
- Home card headings follow the page H1 as h2 rather than restarting the heading order, and the
  menu placements are named, so assistive technology can tell the navigation regions apart
  (#3625206).

## [1.0.0-alpha1] - 2026-09-22
### Added
- The search results page comes from the Varbase Search Base recipe instead of being duplicated
  here. The Rightup keeps its own page design, the Category facet and the news and podcast search
  displays (#3624922).
- The podcast content model comes from the Varbase Podcasts Base recipe instead of being duplicated
  here, and The Rightup overrides the episode page layout rather than shipping a rival copy of it
  (#3624658).
- An episode's audio is one media reference field, so an editor picks an uploaded Audio item or a
  Remote audio item from the media library, the same way they already pick Video or Remote video
  (#3624733).
- The footer ships the pages its policy links point at: Privacy Notice, Terms of Use and
  Accessibility are Canvas pages, so a footer link no longer lands on a missing page. The wording is
  placeholder text a site replaces before launch, not legal advice. The Cookie Policy link is still a
  placeholder anchor with no page behind it.
- The Live Feed ticker is driven by an entity queue (`drupal/entityqueue`) instead of the most recent
  articles, so editors choose what the ticker carries and in what order.
- The search results page matches the design: a Drupal Canvas page at `/search` with the keyword bar,
  the results, and a filter rail of Category, Content Type and Date Published. Results render through a
  new `search_result` node view mode whose display is built in Canvas from the theme's existing
  Featured Card, so a result row carries the image, category eyebrow, title, summary and byline the
  design shows instead of a bare title and snippet. No new component was needed: Featured Card is
  already a horizontal image-and-text row, and at `04_08` columns it lands the design's 260x195 image.
- Category and Content Type are Facets (`drupal/facets`). Date Published is a Views GROUPED exposed
  filter — Past 24 Hours, Past Week, Past Month, Past Year — because Facets cannot produce those:
  its date processor always renders an actual date ("2026", "July 2026"), never a relative window.
  It is exposed on its own block display so the rail can hold it while the keyword bar sits above the
  results; each form carries both fields and hides the half it does not own, which is what keeps the
  keyword through a date change and the date through a new search.

### Fixed
- A fresh install no longer fails on the header region. The Category facet, the search block
  components and the header region are created by config actions, in that order, because a
  recipe imports its config before it runs its actions (#3624946).
- A fresh install no longer renders its content while it imports it. Search indexing moved to
  cron, which removed about 220 of the errors an install used to log (#3624787).
- The header search popover no longer carries the Date Published group. Every display inherits the
  default display's filters, so the results page's date filter rendered inside the header panel too.
- Search barely matched articles. `search_index` is the view mode Search API renders into its index,
  but The Rightup's carried almost no text, so a news article was indexed as little more than its title.
  It now ships the body and description fields, the way Varbase Starter, Educare and Horizon Aid do.
- Results are restricted to content, so a Canvas page no longer appears as a result rendered in full.
- Anonymous visitors get `view any term` AND `view any term name`. Canvas needs both to resolve a term
  reference; without the second it returns NULL and every result row fails to render.

### Changed
- The footer matches the design: the social media icons, the link columns and their spacing.
- The News listing lays its exposed filters out inline rather than stacked.
- `composer.json` requires releases instead of development branches, so The Rightup can be installed
  alongside the tagged Varbase base recipes. It also requires `drupal/canvas` and
  `drupal/better_exposed_filters`, which `recipe.yml` installs but nothing declared: they arrived only
  transitively, which breaks exactly when the other pins are tightened for a release.
- The Navigation sidebar shows The Rightup mark instead of Drupal's default: the admin base recipe
  pointed it at a Varbase profile emblem that does not exist on a Drupal CMS site, so it fell back.
  Now `vartheme_bs5_rightup/logo-icon.svg`, the square mark, which is what fits Navigation's 40x40 cap.
- The site-template card image (`logo.png`, shown in the Drupal CMS installer's template picker) is
  The Rightup square icon rather than the full wordmark, so it reads at card size and matches the way
  Varbase Starter, Educare and Horizon Aid each use a mark rather than a wordmark there.

### Changed
- The header search opens as a full-width bar below the header, the way the design shows it, instead
  of a narrow popover anchored under the icon. Sets `panel_width: full` on the Icon Toggle placement
  in the header region, and repoints that placement at the component version carrying the new prop:
  Canvas resolves inputs against the pinned version, so a placement left on the older version stores
  the input and silently renders the popover anyway.

### Added
- Ship The Rightup editorial content the design calls for: 33 news articles across six categories,
  seven podcast episodes, nine author accounts and 38 images, plus the Canvas pages that present
  them - Home, the six category landings, Podcasts, the Last Call show page, Newsletter, About Us
  and Contact Us - and neutral Main, Footer and Social media menus.
- Require `drupal/varbase_news_base` and repoint the News view and its 19 Canvas content templates
  at the default theme, so News renders through The Rightup components.
- Initialize the Rightup site template recipe and start the `1.0.x` branch: the `type: Site` recipe,
  its bundled Drupal CMS and Varbase base recipes, Canvas components, patterns and content
  templates, default content, and the Vartheme BS5 Rightup theme as the default theme.

### Changed
- Replace the Varbase Starter demo content with The Rightup content above: the five Varbase Canvas
  pages, their 18 media items and the menu links that pointed at them are gone, and the shipped
  Canvas patterns and the Hero Slide and Card Hero component defaults carry The Rightup copy instead of
  Varbase marketing copy.

### Fixed
- Every front-end page returned HTTP 500 after installing on Drupal CMS: the header page region pinned the
  `icon-toggle` and `button` components to versions (`1fabce12570a28f0`, `89760b927a14a505`) that no shipped
  component config declares. The header now references their shipped active versions, and the recipe ships
  the `offcanvas-menu` component config the header depends on.
- The admin favicon and the Gin, Gin Login and Navigation logos 404'd on a Drupal CMS site: the Varbase
  admin base recipe points them at Varbase profile and starter-theme images that do not exist there.
  The Rightup now points Gin and Gin Login at its own theme's `favicon.ico` and `logo.svg`, and the
  Navigation logo at the default provider until the theme ships a square icon.
