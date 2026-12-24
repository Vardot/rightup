[![Varbase](https://raw.githubusercontent.com/Vardot/varbase/11.0.x/images/varbase-logo.png)](https://www.drupal.org/project/varbase)

# The Rightup
[![pipeline status](https://git.drupalcode.org/project/rightup/badges/2.0.x/pipeline.svg)](https://git.drupalcode.org/project/rightup/-/pipelines)
[![The Rightup](https://img.shields.io/badge/The%20Rightup-1.0.14-0d6efc?labelColor=001d38&style=flat-square)](https://git.drupalcode.org/project/rightup/-/pipelines?ref=1.0.14)
[![Automated Functional Testing](https://git.drupalcode.org/project/varbase_project/badges/11.0.x/pipeline.svg)](https://git.drupalcode.org/project/varbase_project/-/pipelines)

A media, news and magazine site template recipe for Varbase, providing a modern recipe-first approach to initializing editorial and newsroom sites.

> **2.0.x is the Drupal 12 line** (`2.0.x-dev`, no release yet). Use 1.0.x on Drupal 11.
> Drupal CMS and the Drupal CMS recipes have no Drupal 12 release yet, so 2.0.x installs on
> `drupal/recommended-project:^12` once its dependencies resolve.

## Overview

Rightup builds on [Drupal CMS Starter](https://www.drupal.org/project/drupal_cms_starter) and assembles a complete site with essential Varbase features through the Recipe Installer Kit.

## Included Features

This recipe bundles:

- **Drupal CMS Core**: Admin UI, Anti-spam, Authentication, Blog, Forms, Media, Privacy, SEO tools
- **Varbase Base**: Admin interface and theming foundation
- **Email**: Easy Email Express integration
- **Theme**: Vartheme BS5 Rightup (Bootstrap 5)
- **Utilities**: Project Browser for managing extensions

## Default Configuration

- Front page: `/home`
- 404 page: `/404`
- Default theme: Vartheme BS5 Rightup
- Blog featured images: Required
- Canvas components: Available for all content types
- Contact form: Modal confirmation
- Page menus: Main, Footer, Utility

## Usage

Install via Drupal Recipe Installer Kit. After installation, you'll be redirected to `/admin/dashboard/welcome`.

## Install on Drupal 12

```bash
composer create-project drupal/recommended-project:^12 PROJECT_DIR_NAME
cd PROJECT_DIR_NAME
composer require drupal/rightup:2.0.x-dev
```

The `2.0.x-dev` branch needs dev stability first; tagged releases do not:

```bash
composer config minimum-stability dev
composer config prefer-stable true
composer require drupal/rightup:2.0.x-dev
```

Then install the site in the browser and choose **The Rightup** in the *Choose a site template* step,
or with core's `dr` (SQLite):

```bash
vendor/bin/dr install "$PWD/recipes/rightup"
```

## After install

Persistent Login (from Varbase Users Base) needs a session cookie lifetime of 0, or the status
report shows a *Session cookie lifetime* error. A recipe cannot set this. Copy
`web/sites/default/default.services.yml` to `web/sites/default/services.yml` if it does not exist,
and set:

```yaml
parameters:
  session.storage.options:
    cookie_lifetime: 0
```

Keep the other `session.storage.options` keys: this parameter replaces core's whole set. Then
rebuild the cache with `vendor/bin/dr cache:rebuild`.

## Brand kit

Change the site's colours in Canvas, **Brand kit**. The kit's colours are Bootstrap 5.3's own
colour variables (Primary is `--bs-primary`, Body text is `--bs-body-color`, Link is
`--bs-link-color`, and so on, plus Bootstrap's named colours `--bs-blue` to `--bs-gray-dark`),
starting at the theme's values. The theme reads them directly,
and the recipe's global CSS derives the rest from them (tints, button states, utilities, focus
rings), so buttons, links, coloured bands and tints follow. Content editors and content admins
can edit the kit.

Canvas counts only code components under "components affected", so it shows 0; the change still
applies to the whole site. Parts the theme draws in fixed colours (for example the Tertiary and
Accent design colours, which are not Bootstrap colours) keep them.

## Add Varbase AI

Apply Varbase AI Base. Its Varbase AI Taxonomy Tagging tags Page by default. To tag News as well,
apply Taxonomy Tagging again:

```bash
ddev composer require drupal/varbase_ai_base:~1
ddev exec vendor/bin/dr recipe:apply ../recipes/varbase_ai_base
ddev exec vendor/bin/dr recipe:apply ../recipes/varbase_ai_taxonomy_tagging \
  --input=varbase_ai_taxonomy_tagging.content_type=news
```

See [Varbase AI Base](https://docs.varbase.vardot.com/developers/understanding-varbase/varbase-ai-recipes/varbase-ai-base).

## Telemetry

Drupal CMS telemetry is off in this project's CI (`DRUPAL_CMS_TELEMETRY=0`). To keep it off on your own install, set `DRUPAL_CMS_TELEMETRY=0` in the environment before installing the site template.

## Learn More

- [Issue #3567072](https://www.drupal.org/project/rightup/issues/3567072)
- [Drupal Recipes](https://www.drupal.org/docs/extending-drupal/drupal-recipes)
