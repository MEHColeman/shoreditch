# The theme — design

## Decisions

- **DES-1 — The stylesheet and script ship as static files in the gem.** Bridgetown's documented route, a companion npm package, was rejected: it is a second release to keep in step and a manual step for each user. Serves: REQ-F-1.
- **DES-2 — The automation rejects unsafe answers and does not escape them.** Escaping was tried: Bridgetown's initializer insertion rewrites backslashes, and an escaped interpolation ran. Serves: REQ-F-6.
- **DES-3 — Excerpts are read with kramdown's HTML parser.** Cutting at the first `</p>` was rejected: it broke blockquotes and code blocks. A new HTML parser gem was not added. Serves: REQ-U-6.
- **DES-4 — The narrow layout is CSS only.** The sidebar's parts become parts of the page with `display: contents`. A menu that opens was rejected. Serves: REQ-U-1.

## Superseded decisions

None.
