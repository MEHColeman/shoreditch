# The theme — stories

## Use cases

**UC-1 — Add the theme to a site.** Actor: Site owner. Goal: a Bridgetown site that looks like the theme. Main flow: 1. the owner, on Ruby 3.3 or later with Bridgetown 2, runs the install automation; 2. answers the two questions; 3. builds the site. Variations: the owner adds the gem and `init :shoreditch` by hand; a file the site has edited is left alone with a note; an unsafe answer is dropped. Serves: REQ-F-1, REQ-F-5, REQ-F-6, REQ-N-2.

**UC-2 — Configure the site.** Actor: Site owner. Goal: the look and details the owner wants. Main flow: 1. the owner sets options, site metadata and front matter; 2. builds the site. Variations: comments are turned on; a contact panel is shown; an accent that could break the style rule falls back to the default. Serves: REQ-F-2, REQ-F-3, REQ-F-4, REQ-U-3, REQ-U-4.

**UC-3 — Read the site.** Actor: Reader. Goal: find a post and read it. Main flow: 1. the reader opens the index; 2. reads the previews; 3. opens a post. Variations: the reader is on a narrow screen, or changes between light and dark. Serves: REQ-U-1, REQ-U-2, REQ-U-5, REQ-U-6, REQ-N-1.

## User stories

- **UC-S-1** (serves REQ-F-1, REQ-F-5, REQ-F-6, REQ-N-2; from UC-1) — As a site owner, I want to add the theme with one command, so that I need not copy its files.
- **UC-S-2** (serves REQ-F-2, REQ-F-3, REQ-F-4, REQ-U-3, REQ-U-4; from UC-2) — As a site owner, I want to set options and front matter, so that I need not fork the theme.
- **UC-S-3** (serves REQ-U-1, REQ-U-2, REQ-U-5, REQ-U-6, REQ-N-1; from UC-3) — As a reader, I want pages that fit my screen and my colour setting, so that posts are easy to read.
