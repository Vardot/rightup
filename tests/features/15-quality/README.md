# 15-quality: Quality

Automated functional acceptance test suite (one parallel CI job: `SUITE=15-quality`).

Run locally:

```bash
FEATURES="tests/features/15-quality/**/*.feature" ddev yarn test:chromium
```

## Features

| Feature file | Description | Scenarios |
| --- | --- | --- |
| `15-01-editorial-accessibility-checker.feature` | Accessibility - Editorial Accessibility Checker permissions | 7 |
| `15-02-accessibility.feature` | Quality - Accessibility (a11y) | 50 |
| `15-03-performance.feature` | Quality - Performance budgets | 6 |
| `15-04-accessibility-structure.feature` | Quality - Accessibility structure | 47 |
| `15-05-component-versions.feature` | Quality - Component versions | 7 |
| `15-06-search-engines.feature` | Quality - Search engines | 10 |

**Total: 127 scenarios across 6 feature files.**
