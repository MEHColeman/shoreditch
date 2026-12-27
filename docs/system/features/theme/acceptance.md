# The theme — acceptance

No feature file checks these entries.

## AC-4 — Settings, comments, automation and gem contents (REQ-F-3, REQ-F-5, REQ-F-6, REQ-U-6)

`just check` runs the unit tests named here.

- `test/test_settings.rb`: an accent that could break the style rule is replaced by the default. A value in an accepted form is kept, even when it names no colour.
- `test/test_settings.rb`: the comments component renders only with all four Giscus values, and not on a post with `comments: false`.
- `test/test_automation.rb` runs the automation with its Thor actions stubbed. It creates `_defaults.yml` only when there is none. It keeps an edited layout and stylesheet, and drops unsafe answers.
- `test/test_settings.rb`: the stylesheet cuts an excerpt at three lines and flattens the block it opens with.
- `test/test_gem_files.rb`: the built gem ships no development files.

## AC-3 — Index excerpts extract by block (REQ-U-6)

Proved at pull request #5. `just check` runs the unit tests named here.

- Index excerpts are balanced HTML whatever block a post opens with.
  `Shoreditch::Excerpt.extract` returns the first top-level prose block —
  a `<p>` or a `<blockquote>` — parsed with kramdown's own HTML parser
  (`input: "html"`); Bridgetown 2 ships no HTML parser gem, and kramdown
  rendered the input, so this adds no dependency.
- A post opening with a fenced code block is previewed by its first
  paragraph: the built demo index shows the code-fence fixture post's
  excerpt as its paragraph with no `highlight` or `<pre>` markup, and the
  blockquote fixture post's excerpt with equal open/close blockquote tags.
- `<!--more-->` still wins, and the pre-marker chunk is re-rendered, so a
  marker placed mid-paragraph yields closed tags.
- The gem has a unit test suite: `bundle exec rake test` (minitest) runs
  eight excerpt cases — 8 runs, 38 assertions, 0 failures at merge — with
  fixtures rendered through the real kramdown GFM + Rouge pipeline.
- The demo builds clean without the four orphaned starter files, and the
  "What's Bridgetown?" opening paragraph uses "alternative" once, in the
  source, the built post, and the built index.

## AC-2 — Install automation exercised and hardened (REQ-F-5, REQ-F-6)

Proved at pull request #3.

- `bin/bridgetown apply` installs the theme end to end on a fresh site:
  `scripts/exercise-automation.sh` scaffolds a site, installs the gem either
  pre-seeded as a path source or straight from RubyGems (`EXERCISE_PRESEED=0`),
  and drives the apply with answers piped on stdin for three paths — both
  prompts answered, both blank, and a hostile answer — asserting the
  initializer parses, the site builds, and both the index and a post render
  `sd-sidebar`.
- An automation-installed site renders as the theme. The automation retires a
  starter layout or stylesheet only when it is exactly the untouched
  `bridgetown new` scaffold (whitespace aside), and repoints the pages that
  named a retired layout by editing only their front matter — never a
  `layout:` line in body text or a code fence. A file the site has edited is
  left in place with a note.
- A prompt answer cannot inject code. Answers carrying a quote, a backslash, a
  newline, or a Ruby interpolation (`#{`, `#@`, `#$`) are rejected rather than
  escaped — escaping is unreliable because Bridgetown's `add_initializer`
  insertion rewrites backslashes, which reactivated an escaped `#{` in
  testing and executed it at site load. A rejected answer is dropped with a
  note to set that option by hand.
- The pure `bundle add shoreditch` install route is proven: with shoreditch
  1.1.0 live on RubyGems, the `EXERCISE_PRESEED=0` run passed all three answer
  paths against the real registry (2026-08-08).

## AC-1 — Theme regressions fixed (REQ-F-3, REQ-N-1)

Proved at pull request #2.

- The production demo build passes the CI smoke checks: esbuild and
  `bridgetown build` run clean on Node 22, `output/index.html` and
  `output/shoreditch/shoreditch.css` exist, and `sd-sidebar` appears in the
  built index.
- The demo renders the theme's own stylesheet. The starter frontend is an
  empty stub (67 bytes built) and overrides nothing.
- The CHANGELOG "Unreleased" section and the branch's diff agree in both
  directions — every entry maps to code, every change has an entry.
- The `accent` option reaches the page and is validated: the regex is fully
  anchored, every branch excludes the characters that could close the
  declaration or the `<style>` element, invalid values fall back to the
  default, and the emitted value is HTML-escaped. A hostile config value
  cannot inject CSS.
- Comments stay off unless all four Giscus keys are configured; the built
  demo output carries no Giscus script.
- Light and dark both render correctly on the index, a post, `/cv/` and a
  tag page — user-verified, including the light Rouge palette.
- The README documents the shipped behaviour: the per-page sidebar
  overrides, `--sd-rule-strong`, the compact mobile header band, and the
  Node 22 requirement.
- No unescaped ERB output exists in components, layouts, or the demo; the
  first-paint theme script whitelists its localStorage value; the vendored
  icons are plain path data (CC0, attributed); the theme makes no external
  network request except opt-in Giscus.
