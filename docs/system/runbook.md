# Runbook

How the theme is installed, released, taken back and restored. `README.md` holds
the options a site owner can set.

## Install in a site

1. In the site's folder, run `bin/bridgetown apply https://github.com/MEHColeman/shoreditch`. `README.md` also gives the steps by hand.
2. Build the site and look at an index page and a post.

To update, run `bundle update shoreditch`.

## Work on the theme

1. Install Ruby 3.3 or later and Node 22 or later.
2. In `demo/`, run `bundle install`, then `npm ci`, then `bin/bridgetown start`.
3. In the top folder, run `bundle install`, then `bundle exec rake test`.

## Put the demo site live

A push to `master` builds the demo and publishes it to GitHub Pages. The workflow
is `.github/workflows/demo.yml`. A failed build leaves the last good site live.

## Release the gem

1. Set the version in `lib/shoreditch/version.rb`.
2. In `CHANGELOG.md`, move the entries under "Unreleased" to the new version.
3. In `demo/`, run `bundle lock`. The demo build fails when its lock file names the old version, so this goes in the same commit.
4. When the install automation changed, run `scripts/exercise-automation.sh`.
5. Commit to `master`. Tag the commit with the bare version, such as `1.2.0`, and push both.
6. Run `gem build shoreditch.gemspec`, then `gem push` with the file it made. RubyGems asks for a one-time password.
7. Run `EXERCISE_PRESEED=0 scripts/exercise-automation.sh`. It installs the published gem in a new site.

## Roll back

- **The demo:** revert the commit on `master`. The push publishes the demo again.
- **A bad release:** publish a corrected version with a higher number. RubyGems does not accept the same number twice.
- **A site that took a bad release:** name the earlier version in its `Gemfile` and run `bundle install`. Version 1.1.0 is the only one published so far, so it has no earlier one to go back to.

## Back up and restore

| What | Where it is kept |
|---|---|
| The code and the documents | GitHub, and each clone |
| The published gem | RubyGems. `gem fetch shoreditch` downloads it |
| The demo site | Built from `demo/` at each push |

The theme stores no data. In the reader's browser it keeps one setting, the choice of light or dark.

## When something is wrong

- A change to the styles does not appear: check that `node --version` prints 22 or later.
- A change to a component does not appear: restart `bin/bridgetown start`.
- The accent colour is not the one that was set: the value is not a CSS colour the theme accepts, so it used its own.
- The demo workflow fails after a release: run `bundle lock` in `demo/` and commit the lock file.
