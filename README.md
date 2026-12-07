# MaverickHQ's Homebrew tap

Homebrew formulae for MaverickHQ's tools.

| Formula | What it installs |
|---|---|
| `herdr-pager` | [herdr-pager](https://github.com/MaverickHQ/herdr-pager): a 1990s-style pager for the coding agents in herdr. `pager-bridge` for macOS on Apple Silicon, and the firmware its setup page flashes. |
| `llm-bar` | [llm-bar](https://github.com/MaverickHQ/llm-bar): an LLM pager kit for a 640×172 ESP32-S3 bar, with travel-bar, a bus pager. `llm-bar` for macOS on Apple Silicon, its apps, and the firmware its setup page flashes; `brew services start llm-bar` runs it at login. |

```sh
brew install maverickhq/tap/herdr-pager
pager-bridge setup

brew install maverickhq/tap/llm-bar
llm-bar setup
```

Each formula is written by its project's release workflow, pinned by sha256 to the archive that release built and published, and copied here by the maintainer. Don't change a formula in this repository: change its template in the project (herdr-pager's is `contrib/homebrew/herdr-pager.rb.tmpl`, llm-bar's `contrib/homebrew/llm-bar.rb.tmpl`).

The formulae are licensed under Apache-2.0 (`LICENSE`); the software they install has its own licences, listed in each project.
