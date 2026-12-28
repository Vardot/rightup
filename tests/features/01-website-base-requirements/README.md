# 01-website-base-requirements — Website Base Requirements

Automated functional acceptance test suite (one parallel CI job: `SUITE=01-website-base-requirements`).

Run locally:

```bash
FEATURES="tests/features/01-website-base-requirements/**/*.feature" ddev yarn test:chromium
```

## Features

| Feature file | Description | Scenarios |
| --- | --- | --- |
| `01-00-front-end-pages-warm-up.feature` | Website Base Requirements - Front-end pages warm-up | 22 |
| `01-01-welcome-tour.feature` | The admin dashboard should be displayed after login | 1 |
| `01-02-user-registration.feature` | Website Base Requirements - User Registration - Only admins login | 3 |
| `01-03-user-roles.feature` | Website Base Requirements - User Roles - Simple Roles | 1 |
| `01-04-input-formats.feature` | Content Editing - Rich Text Editor - Input formats | 2 |
| `01-05-website-languages.feature` | Website Base Requirements - Website Languages - Internationalization | 3 |
| `01-06-front-end-pages.feature` | Website Base Requirements - Front-end pages (working header/footer, landmarks, language, no JS errors) across Canvas pages, news articles and content pages | 29 |
| `01-07-default-theme-settings.feature` | Website Base Requirements - Default theme settings (sticky header: default on, scrolled state, enable/disable) | 8 |
| `01-08-header-newsletter-call-to-action.feature` | Website Base Requirements - Header newsletter call to action (the header Newsletter button links to, and opens, the newsletter page) | 6 |
| `01-09-varbase-dashboard.feature` | The Varbase welcome dashboard shows each editorial role what it needs | 8 |

**Total: 83 scenarios across 10 feature files.**
