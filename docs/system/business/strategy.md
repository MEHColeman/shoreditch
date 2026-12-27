# Goals and strategy

The goals are in `docs/backlog/goals.md`, and each names its driver. This page says how the project means to reach them. [fact: docs/backlog/goals.md]

## Which goals come first

GOAL-3 comes first. A corrected preview of posts is finished and is not in a published version. [judgement]

GOAL-1 follows, with more tests, because the page layouts a reader sees have no unit test. [judgement]

GOAL-2 is met. [fact: docs/backlog/goals.md GOAL-2]

## How

- **STRAT-1** — Make each colour and size a named setting, so that a site changes the look without a copy of the theme. Serves: GOAL-1. [fact: README.md, "Customising"]
- **STRAT-2** — Load nothing from another company unless the site asks for it. Serves: GOAL-1. [fact: docs/system/features/theme/requirements.md REQ-N-1]
- **STRAT-3** — Ship the styles and the script inside the gem, so that one command updates everything. Serves: GOAL-2. [fact: docs/system/features/theme/design.md DES-1]
- **STRAT-4** — Refuse an unsafe answer during the install, and never try to repair it. Serves: GOAL-2. [fact: docs/system/features/theme/design.md DES-2]
- **STRAT-5** — Build the demo site from the theme's own code at each push, so that the demo shows the theme as it is. Serves: GOAL-3. [fact: .github/workflows/demo.yml]
- **STRAT-6** — Publish from a pushed version tag, with no password at a terminal. Planned and not built. Serves: GOAL-3. [fact: https://github.com/MEHColeman/shoreditch/issues/6]

## What is given up

- Older versions of Ruby, Node and Bridgetown. [fact: docs/system/context.md]
