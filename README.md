# ClinicPad — Page Object Model demo

A tiny invented app to demo the POM refactor.

**The app:** ClinicPad. A receptionist logs in and registers a patient.

> The app and specs are illustrative — they are not meant to be run.

## Layout

```
pom-demo/
├── backend/                  # Rails backend — NEVER changes in this story
│   ├── config/routes.rb
│   └── app/{controllers,models}/
│
├── frontend_legacy/          # FE v1 — ERB, Rails ids, tables, flash banners
│   └── app/views/{sessions,patients}/
│
├── frontend_modern/          # FE v2 — React, data-testids, cards, toasts
│   └── src/{pages,components}/
│
└── spec/
    ├── 1_before_pom/         # ONE giant example, inline selectors, XPaths,
    │                         #   duplicated login — the "before" picture
    ├── 2_after_pom/          # workflow narrative, zero selectors — "after"
    └── support/
        ├── pages/base_page.rb        # same BasePage as qa-regression
        ├── pages.rb                  # FRONTEND=legacy|modern switch
        ├── test_data.rb              # constants, one place to update copy
        └── pages/
            ├── legacy/{login,patients}.rb   # same public API...
            └── modern/{login,patients}.rb   # ...different guts
```

## The punchline

`Legacy::Pages::Login` and `Modern::Pages::Login` expose the **same methods**
(`log_in`, `expect_logged_in`; `open`, `add`, `expect_patient_added`,
`expect_patient_listed`). Everything that changed between the two front-ends —
routes, selectors, button labels, banner vs toast, form page vs modal — lives
**inside** the page classes.

So when the front-end is rewritten:

| | Without POM | With POM |
|---|---|---|
| Files to edit | every spec that touches the page | the 2 page classes |
| Spec files changed | all of them | **0** |
| Risk | miss one XPath → flaky suite | compiler-like: one place, one diff |

Switch front-ends without touching a single spec:

```bash
FRONTEND=legacy rspec spec/2_after_pom
FRONTEND=modern rspec spec/2_after_pom
```
