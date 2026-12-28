# Run the acceptance features with cucumber, in the strict form: an undefined or
# pending step fails the run, and so does a run of no scenario. A scenario
# tagged @known-defect is left out.
# Runs directly when cucumber is on the path.
# Otherwise it runs this recipe again inside the project's development image
# with podman: localhost/dev-<name>:current, <name> being the project's top
# folder in lower case, or localhost/dev-default:current when that image does
# not exist. Arguments go to the runner. Added by features-scaffold.
[positional-arguments]
features *args:
    #!/usr/bin/env bash
    set -euo pipefail
    if command -v cucumber >/dev/null 2>&1; then
        export CUCUMBER_PUBLISH_QUIET="${CUCUMBER_PUBLISH_QUIET:-true}"
        out="$(mktemp)"
        trap 'rm -f "$out"' EXIT
        cucumber --strict --tags 'not @known-defect' "$@" | tee "$out"
        # An old cucumber reads the tag filter as a name, runs nothing and passes.
        if grep -q '^0 scenarios' "$out"; then
            echo "features: no scenario ran (cucumber $(cucumber --version))" >&2
            exit 1
        fi
        exit 0
    fi
    command -v podman >/dev/null 2>&1 || {
        echo "features: cucumber is not on the path and podman is not either" >&2
        exit 1
    }
    top="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
    common="$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || echo "$top/.git")"
    main="$top"
    case "$common" in */.git) main="${common%/.git}" ;; esac
    name="$(basename "$main" | tr '[:upper:]' '[:lower:]')"
    image="localhost/dev-$name:current"
    podman image exists "$image" 2>/dev/null || image="localhost/dev-default:current"
    cmd=(podman run --rm --userns=keep-id -e HOME=/tmp -v "$top:$top:Z")
    case "$common/" in "$top"/*) ;; *) cmd+=(-v "$common:$common:z") ;; esac
    exec "${cmd[@]}" -w "$top" "$image" just features "$@"

# The unit tests.
test:
    rake test

# Everything the check service runs on each pushed head, in the image of
# containers/check/Containerfile. Two things the project runs are left out.
# The demo build and its smoke checks need Node 22 and the npm packages; the
# demo workflow on GitHub runs them for each pull request and push to master.
# scripts/exercise-automation.sh needs the network, to make a new site.
check: test features
