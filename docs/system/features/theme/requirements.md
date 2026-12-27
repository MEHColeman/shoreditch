# The theme — requirements

## Functional

- **REQ-F-1** (must) — `init :shoreditch` gives a site the theme's layouts, components, stylesheet and script through the source manifest. The site adds no npm package and no esbuild entry. Serves: GOAL-2. Verified by: unverified
- **REQ-F-2** (must) — A site can set `accent`, `sidebar_side`, `logo_legend`, `logo_shape`, `logo_legend_shape` and `comments`. An `accent` is used when it is `#` and 3 to 8 hex digits, an `rgb()` or `hsl()` call, or a single word. Any other value is replaced by the default, so it cannot break out of the style rule. The theme does not check that the value names a real colour. The unit tests check `accent` and `comments`; no entry checks the other four options. Serves: GOAL-2. Verified by: unverified
- **REQ-F-3** (must) — Comments are off unless all four Giscus values are set. A post turns them off with `comments: false`. Serves: GOAL-1. Verified by: AC-1, AC-4
- **REQ-F-4** (should) — Each page has a title and a description, Open Graph and Twitter tags, `noindex` on request, and icon links only for files the site has. Serves: GOAL-1. Verified by: unverified
- **REQ-F-5** (must) — The install automation adds the gem and `init :shoreditch`, asks for an accent and a badge text, and creates `src/_posts/_defaults.yml` only when there is none. Apart from the Gemfile and `config/initializers.rb`, it changes an existing file only when it is exactly the untouched `bridgetown new` scaffold, or to repoint the front matter of a page that used a layout it removed. Serves: GOAL-2. Verified by: AC-2, AC-4
- **REQ-F-6** (must) — The automation drops an answer that holds a double quote, a backslash, a line break or a Ruby interpolation. Serves: GOAL-2. Verified by: AC-2, AC-4

## UI

- **REQ-U-1** (must) — At 60rem and wider the page has two columns, with the sidebar on the chosen side. Below that the sidebar is a header band, with no menu to open. Serves: GOAL-1. Verified by: unverified
- **REQ-U-2** (must) — Light and dark follow the reader's system setting. A button changes them, the choice is kept, and it is applied before the first paint. AC-1 records that both modes were seen to render; no entry checks the button, the kept choice or the first paint. Serves: GOAL-1. Verified by: unverified
- **REQ-U-3** (must) — The sidebar shows the logo, badge, site title, tagline and the pages that set `nav_order`. Front matter changes these for one page. Serves: GOAL-1. Verified by: unverified
- **REQ-U-4** (should) — A page with `include_details: true` shows the author's contact details that are filled in. The email address is joined by the script, so the HTML never holds it whole. Serves: GOAL-1. Verified by: unverified
- **REQ-U-5** (must) — A post shows its date, any `last_updated` and `last_verified` dates, its tags, related posts and image credits, when it has them. Serves: GOAL-1. Verified by: unverified
- **REQ-U-6** (must) — An index entry previews the text before `<!--more-->`, or else the first paragraph or blockquote, set as plain text on at most three lines. A post with neither shows its first block. Serves: GOAL-1. Verified by: AC-3, AC-4

## Non-functional

- **REQ-N-1** (must) — The theme makes no request to another site, except to Giscus when comments are on. Serves: GOAL-1. Concern: STK-2. Verified by: AC-1
- **REQ-N-2** (must) — The gem needs Ruby 3.3 or later and Bridgetown 2. Serves: GOAL-2. Concern: STK-1. Verified by: unverified
