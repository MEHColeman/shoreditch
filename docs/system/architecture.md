# shoreditch — architecture

The theme is a gem. A site loads it when it builds. The result is static files
with the theme's stylesheet and script.

## Context

```mermaid
C4Context
    title shoreditch — who uses it
    Person(owner, "Site owner", "Builds a site with the theme")
    Person(reader, "Reader", "Reads the site")
    System(theme, "shoreditch", "Bridgetown theme")
    System_Ext(bridgetown, "Bridgetown", "Builds the site")
    System_Ext(rubygems, "RubyGems", "Holds the released gem")
    System_Ext(pages, "GitHub Pages", "Serves the demo site")
    System_Ext(giscus, "Giscus", "Comments, only when turned on")
    Rel(owner, rubygems, "Installs the theme from")
    Rel(owner, bridgetown, "Runs")
    Rel(bridgetown, theme, "Loads")
    Rel(theme, pages, "Publishes its demo to")
    Rel(reader, pages, "Reads the demo on")
    Rel(theme, giscus, "Loads comments from")
```

## Containers

```mermaid
C4Container
    title shoreditch — its parts
    Person(owner, "Site owner")
    Person(reader, "Reader")
    System_Boundary(theme, "shoreditch") {
        Container(plugin, "Plugin", "Ruby and ERB", "Options, layouts, components, excerpts")
        Container(assets, "Browser files", "CSS and JavaScript", "Look, theme button, email link")
        Container(automation, "Install automation", "Ruby script", "Adds the theme to a site")
        Container(demo, "Demo site", "Bridgetown", "Shows the theme")
    }
    Rel(owner, automation, "Applies")
    Rel(automation, plugin, "Adds to a site")
    Rel(plugin, assets, "Ships")
    Rel(demo, plugin, "Uses from the parent folder")
    Rel(reader, assets, "Runs in the browser")
```

## Deployment view

The theme has no server of its own.

| Part | Where it runs | What starts it |
|---|---|---|
| The gem | RubyGems holds it. It runs on the site owner's computer or build server, while a site is built | The site owner's build |
| The stylesheet and the script | The reader's browser, from the site that uses the theme | The reader opens a page |
| The demo site | GitHub Pages, at shoreditch.mehcoleman.com | A push to `master` runs `.github/workflows/demo.yml` |
| Comments, when a site turns them on | Giscus, in the reader's browser | The reader opens a post |
| The checks | A container built from `containers/check/Containerfile` | A pushed commit |

A merge puts the demo live. It does not change the gem that sites use: a release does, and `docs/system/runbook.md` gives the steps.

## Component map

| Path | Holds |
|---|---|
| `lib/shoreditch.rb` | The initializer, the options and the colour check |
| `lib/shoreditch/excerpt.rb` | Index excerpts |
| `lib/shoreditch/icons.rb` | Icon paths for the contact panel |
| `layouts/shoreditch/` | `default`, `post` and `page` |
| `components/shoreditch/` | Sidebar, contact panel, comments, icon links, post summary |
| `content/shoreditch/` | The stylesheet and the script |
| `bridgetown.automation.rb` | The install automation |
| `demo/` | The demo site, built and published by `.github/workflows/demo.yml` |

## Layering rules

- The browser files are static. A site's settings reach them through the layout,
  as with the accent colour.
- A component is given what it needs, such as the site. It has no other access.
- A site's own files and stylesheet take precedence over the theme's.
