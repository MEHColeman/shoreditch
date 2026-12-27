# Charter

## Purpose

Shoreditch is a theme for technical blogs built with Bridgetown, a program that makes websites from text files. It has a sidebar and a wide text column, in light and dark. [fact: README.md]

## The problem

- Code samples wrap in a narrow column and become hard to read. [judgement]
- Before version 1.0.0 a site owner had to copy the whole theme and edit it in place to use it. [fact: CHANGELOG.md, 1.0.0]
- The earlier version loaded fonts from another company's server, which told that company about each reader. [fact: CHANGELOG.md, 1.0.0]

## Who it is for

- People who build a blog with Bridgetown. [fact: docs/system/context.md]
- The readers of those blogs. [fact: docs/system/context.md]

## Motivation

- The maintainer's own blog uses the theme, and one published gem keeps the theme apart from the blog's content. [fact: docs/seed.md]
- The theme is public so that others can use it too. [fact: docs/backlog/goals.md GOAL-3]

## Constraints

- It needs Ruby 3.3 or later and Bridgetown 2, and Node 22 or later to build a site. [fact: docs/system/context.md]
- It is under the MIT licence. The copyright notice of Hyde, the theme it came from, stays. [fact: README.md, "Licence"]
- The repository is public, so the demo site holds placeholder content only. [fact: docs/system/context.md]

## How success is measured

- Code samples of 80 characters do not wrap. [fact: docs/backlog/goals.md GOAL-1]
- A site adds the theme with one command and updates it with one command. [fact: docs/backlog/goals.md GOAL-2]
- The theme is on RubyGems and the demo site is live. [fact: docs/backlog/goals.md GOAL-3]

## Known gaps

- The README describes index previews that are not in the published version, 1.1.0. That version can still show a broken preview for a post that opens with a quotation or a code sample. [fact: CHANGELOG.md, Unreleased]
- The unit tests cover the index previews, the settings, the comments, the install automation and the gem's file list. The page layouts have none. [fact: docs/system/features/theme/acceptance.md AC-4]
