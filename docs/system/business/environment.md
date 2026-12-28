# Business environment

The drivers are why the goals exist. Each goal in `docs/backlog/goals.md` names one. [fact: docs/backlog/goals.md]

## Motivations

- **DRV-1** — A technical post holds code, so its page needs a column that shows 80 characters without a wrap. [fact: README.md]
- **DRV-2** — A theme that must be copied and edited in place is hard to update. [judgement]
- **DRV-3** — A site can take a change with one command only after a release is published. [judgement]

## Factors outside the project

- **DRV-4** — The theme depends on Bridgetown 2. A new major version of Bridgetown can need a new version of the theme. [fact: shoreditch.gemspec]
- **DRV-5** — Bridgetown's frontend build needs Node 22. On an older one the build fails while the site still serves, so a change to the styles never appears. [fact: README.md, "Development"]
- **DRV-6** — RubyGems asks the maintainer for a one-time password at each release, so no release happens without them. [fact: docs/seed.md, "Current state"]
- **DRV-7** — GitHub Pages serves the demo site, and Giscus holds the comments of a site that turns them on. [fact: docs/system/architecture.md]
- **DRV-8** — Readers care about being tracked, so the theme loads nothing from another company by default. [judgement]

## Rules that bind it

- The MIT licence, with the copyright notice of the original theme. [fact: README.md, "Licence"]
- Brand icons come from Simple Icons, which puts them in the public domain. [fact: README.md, "The contact panel"]
- The demo holds no real contact details. [fact: docs/seed.md, "Conventions"]
