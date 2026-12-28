# shoreditch — seed

Agent-facing orientation. Read this before exploring.

## What this is

**Shoreditch**, a two-column Bridgetown theme for technical blogging,
distributed as a gem-based plugin. Public, MIT.

**Stack:** Ruby 3.3 or later, a Bridgetown 2 plugin, with ERB, CSS and a little
JavaScript.

Repo: `MEHColeman/shoreditch`. Default branch **`master`** (not `main`).
Demo site: shoreditch.mehcoleman.com, built from `demo/` by GitHub Pages.

## History worth knowing

Shoreditch began as a fork of Mark Otto's **Hyde** (`poole/hyde`, 2013), was
taken over and renamed in April 2020, and reached 0.9.0 as a **Jekyll** theme
before going dormant in September 2022.

Version 1.0.0 is a Bridgetown rewrite, not a port. Nothing upgrades in place
from 0.9.0. The Jekyll implementation is in git history; `_sass/hyde.sass` and
`_sass/poole.sass` no longer exist.

`LICENSE.md` still carries **Copyright (c) 2013 Mark Otto**, and the README
credits Hyde and Flexible Jekyll. That attribution stays regardless of how much
has been rewritten.

The `framework` branch is a historical remnant — identical to an old `master`
— from when the theme and Mark's blog content shared one repository. The blog
now lives separately in `MEHColeman/blog`.

## Layout

```
lib/shoreditch.rb       The initializer. Registers the source manifest and the
                        accent / sidebar_side / logo_legend / logo_shape /
                        logo_legend_shape / comments options, plus the CSS
                        colour validator used for accent.
lib/shoreditch/icons.rb Inline SVG path data for the contact panel. Brand marks
                        vendored from Simple Icons (CC0); email/phone/file/link
                        drawn by hand. GENERATED, but edit by hand — there is no
                        regeneration script.
lib/shoreditch/excerpt.rb  Index excerpt extraction: <!--more--> wins, else the
                        first top-level prose block, parsed with kramdown's own
                        HTML parser (Bridgetown 2 ships no HTML parser gem).
lib/shoreditch/version.rb
layouts/shoreditch/     default.erb, post.erb, page.erb
components/shoreditch/  Ruby components with sidecar .erb templates:
                        sidebar, head_icons, post_summary, details, comments
content/shoreditch/     shoreditch.css and shoreditch.js — shipped as STATIC
                        FILES through the source manifest
bridgetown.automation.rb  For `bin/bridgetown apply`
Rakefile, test/         Unit tests (minitest): the excerpt, the settings, the
                        comments, the automation and the gem's file list.
                        Excluded from the gem.
demo/                   A Bridgetown site consuming the theme from ..
                        Published to GitHub Pages. Excluded from the gem.
features/, justfile     `just check` runs the unit tests and the Cucumber
                        features. Excluded from the gem.
containers/check/       The image the check service runs `just check` in.
                        Excluded from the gem.
```

## How the frontend reaches a consuming site

Deliberately **not** via npm. Bridgetown's documented route for plugin frontend
assets is to publish a companion NPM package and have users add an import to
their esbuild entry points. For a theme this size that means a second registry
to keep version-synced and a manual step for every user.

Instead the CSS and JS live under `content/`, which the source manifest
publishes as static files, and the layout links them at `/shoreditch/*`. There
is nothing to import and nothing to publish twice. `bundle update shoreditch`
delivers a new version.

Anything themeable is a custom property on `:root`. A consuming site's own
stylesheet loads after the theme's, so overriding never requires a fork.

## Commands

| | |
| --- | --- |
| `gem build shoreditch.gemspec` | Build the gem |
| `bundle exec rake test` | Run the unit tests |
| `just check` | What the check runs: the unit tests and the features. It needs the gems of `containers/check/Containerfile` |
| `cd demo && bin/bridgetown start` | See changes — the fastest loop |
| `cd demo && bin/bridgetown build` | Build the demo |
| `scripts/exercise-automation.sh` | Exercise the install automation against a fresh site |

Requires Ruby 3.3+ and **Node 22** — not advisory. Bridgetown's
`config/esbuild.defaults.js` calls `fs.globSync`, a Node 22 API. On Node 20 the
frontend build throws while `bin/bridgetown start` carries on serving, so
stylesheet edits silently never reach the browser and the old bundle is served
indefinitely. `demo/.nvmrc` pins it; nvm's global default may not.

## Conventions

- **ERB, not Liquid.** Bridgetown 2 is ERB-first.
- **Components take what they need explicitly.** A `Bridgetown::Component` has
  no implicit access to `site`, so `Sidebar` and `HeadIcons` are passed it.
  Forgetting this fails at render with `undefined method for nil`.
- **CSS classes are `sd-` prefixed**, so a consuming site's own classes never
  collide.
- **Namespaced folders** (`layouts/shoreditch/…`) so consumers can override a
  single layout without shadowing the lot.
- **Demo content is placeholder only.** No real contact details — the demo is
  public and is not Mark's CV.

## Docs

| | |
| --- | --- |
| `docs/seed.md` | This file — orientation |
| GitHub issues | Outstanding work, each issue with its own context block (`task-store`) |
| `docs/record/journal/` | What happened and why, one file per entry |
| `docs/system/features/` | One folder per feature (now only `theme/`), each with its requirements, stories, design and acceptance. `theme/acceptance.md` holds the facts proven by review at merge time. The whole-project documents sit directly under `docs/system/` |
| `docs/system/architecture.md`, `context.md`, `actors.md` | The parts, who it is for, and the actors |
| `docs/system/business/` | The charter, drivers, stakeholders, scope and strategy |
| `docs/system/runbook.md` | How to install, release and roll back |
| `docs/record/test-results.md` | Each acceptance entry and the test that covers it |
| `docs/backlog/goals.md` | What the project is for |
| `README.md` | Theme documentation for users |
| `CHANGELOG.md` | What changed and what was removed, per release |

## Current state

**1.1.0 is live on RubyGems** (2026-08-08) — the first published version.
1.0.0 stays git-only: the restorations and fixes that followed it (merged via
PR #2, reviewed against agreed criteria — see
`docs/system/features/theme/acceptance.md`) are what
1.1.0 rolls in, so the registry never serves the known-defective release.
`bundle add shoreditch` works, proven end to end by the no-preseed automation
exercise. `MEHColeman/blog` consumes the theme as `gem "shoreditch", "~> 1.1"`
(switched 2026-08-09).

The demo is live at **<https://shoreditch.mehcoleman.com/>** — Pages with
GitHub Actions as the source, HTTPS enforced, deployed on every push to
master.

Release process: bump `lib/shoreditch/version.rb`, roll the changelog, refresh
`demo/Gemfile.lock` (`cd demo && bundle lock`) **in the same commit** — the
demo deploy runs bundler frozen, so a lockfile still naming the old version
fails the workflow, which is what reddened the two runs around the 1.1.0
release — then commit to master, tag (bare version, no `v` — matching
`0.9.0`), push, and `gem push`. Mark runs the push in a real terminal, since
the account's API key demands an OTP per push and the in-session runner has
no interactive stdin.

## Traps worth knowing

- **`HashWithDotAccess::Hash` routes unknown methods to key lookups.** So
  `data.class` returns the class name, and `metadata.author.present?` returns
  `nil` rather than calling ActiveSupport — silently disabling anything guarded
  by it. Only call methods `Hash` genuinely defines on these objects.
- **A site's stylesheet loads after the theme's**, by design, so a consuming
  site can override without forking. The starter CSS that `bridgetown new`
  generates uses that precedence to trample the theme — its `main` rule pulls
  `.sd-main` out of the grid. This cost the demo its entire appearance for
  months and was invisible until someone rendered it.
- **Component `.erb` sidecars are cached.** Editing one needs a server restart;
  content and layout edits hot-reload.
- **ERB output is escaped**, so an attribute injected as a whole string arrives
  as `aria-current=&quot;page&quot;`. Interpolate the *value*, not the attribute.

## Identifiers

| Prefix | Defined in | Covers |
|---|---|---|
| `GOAL` | `docs/backlog/goals.md` | goals |
| `REQ-F`, `REQ-U`, `REQ-N` | the `requirements.md` of a feature | functional, UI and non-functional requirements |
| `UC`, `UC-S` | the `stories.md` of a feature | use cases and user stories |
| `AC` | the `acceptance.md` of a feature | acceptance entries |
| `DES` | the `design.md` of a feature | design decisions |
| `DRV`, `STK`, `SCOPE`, `STRAT` | `docs/system/business/` | drivers, stakeholders, scope and strategy |
