# Test results

No test was run for this table. No check result is recorded for the tip of `master` when this was written, commit `a52ceaa`. So no entry says pass.

4 entries: 0 pass, 0 fail, 3 not run, and 1 with no automatic check. Each entry also holds facts that were checked by hand when it was delivered.

| Result | Entry | Checked by |
|---|---|---|
| not run | AC-1 | `.github/workflows/demo.yml`, in part: it builds the demo and looks for the index page, the stylesheet and the sidebar. The colours have no automatic check. AC-4 covers the accent and the comments |
| no automatic check | AC-2 | `scripts/exercise-automation.sh`, which a person starts because it needs the network |
| not run | AC-3 | `test/test_excerpt.rb`, for the previews. `just test` runs it |
| not run | AC-4 | `test/test_settings.rb`, `test/test_automation.rb` and `test/test_gem_files.rb` |
