# Experimental Design

Chess moves for coding with LLMs. Built with [mdBook](https://github.com/rust-lang/mdBook) and published to GitHub Pages.

## Install

- mdBook **0.5.4** (pinned in `.github/workflows/deploy.yml`): `cargo install mdbook --version 0.5.4 --locked`, or download a binary from the [release page](https://github.com/rust-lang/mdBook/releases/tag/v0.5.4).
- Graphviz (for `dot`): `brew install graphviz` or `apt-get install graphviz`.

## Write locally

```sh
mdbook serve --open
```

## Add a page

Create the Markdown file under `src/`, then add a line for it to `src/SUMMARY.md`.
To promote a draft chapter, fill in its empty `()` link with the new file's path.

## Add a diagram

1. Write `diagrams/<name>.dot`.
2. Run `./scripts/render-diagrams.sh`.
3. Embed it: `![alt text](img/diagrams/<name>.png)` (adjust the relative path from the page).
4. Commit both the `.dot` and the `.png`.

## Deploy

Push to `main`. GitHub Actions builds the book and deploys it to Pages.
