<p align="center">
  <img src="assets/banner.svg" alt="PyModel: official Homebrew tap, command-line tools for macOS and Linux" width="100%">
</p>

<p align="center">
  <a href="https://github.com/PyModel/homebrew-tap/actions/workflows/tests.yml"><img src="https://img.shields.io/github/actions/workflow/status/PyModel/homebrew-tap/tests.yml?branch=main&style=flat-square&logo=homebrew&logoColor=white&label=brew%20test-bot" alt="brew test-bot status"></a>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#releases">Releases</a> ·
  <a href="#update-and-uninstall">Update and uninstall</a> ·
  <a href="#support">Support</a> ·
  <a href="https://pymodel.com">pymodel.com</a>
</p>

Official [Homebrew](https://brew.sh) formulae for [PyModel](https://github.com/PyModel) tools. Each formula installs a prebuilt binary for macOS or Linux, on arm64 or x86_64, and pins its SHA-256 checksum.

## Install

| Formula | What it does |
| --- | --- |
| [`agy-fast-rs`](https://github.com/PyModel/agy-fast-rs) | MCP server and CLI accelerator for Google Antigravity |
| [`gemini-gateway`](https://github.com/PyModel/gemini-mcp) | Local Gemini gateway with OpenAI, Anthropic, Vertex, and MCP APIs |
| [`pythinker-code`](https://github.com/PyModel/pythinker-code) | AI coding agent for your terminal |
| `posrail-flash` (private) | POS Rail verification, safety guard and agent memory tools |

Run the command for the tool you want:

```sh
brew install pymodel/tap/agy-fast-rs
brew install pymodel/tap/gemini-gateway
brew install pymodel/tap/pythinker-code
brew install pymodel/tap/posrail-flash
```

`posrail-flash` downloads from a private repository. Run `gh auth login` first with an account that can read it. Other accounts get a sign-in message.

The full name `pymodel/tap/<formula>` adds the tap and trusts only that formula. You do not need to run `brew tap` first.

### First run

| Formula | Start with |
| --- | --- |
| `agy-fast-rs` | `agy-fast install`, then `agy-fast doctor` |
| `gemini-gateway` | `gemini-gateway init`, then follow the [setup steps](https://github.com/PyModel/gemini-mcp#how-it-works) |
| `pythinker-code` | `pythinker` in your project directory |
| `posrail-flash` | `posrail-flash --help` in your POS Rail checkout |

`brew info pymodel/tap/<formula>` shows the setup notes for `agy-fast-rs` and `gemini-gateway` again.

## Releases

| Formula | Latest | Downloads | Notes |
| --- | --- | --- | --- |
| `agy-fast-rs` | <a href="https://github.com/PyModel/agy-fast-rs/releases/latest"><img src="https://img.shields.io/github/v/release/PyModel/agy-fast-rs?style=flat-square&logo=github&logoColor=white&label=Release&color=0F172A" alt="agy-fast-rs latest release"></a> | <a href="https://github.com/PyModel/agy-fast-rs/releases"><img src="https://img.shields.io/github/downloads/PyModel/agy-fast-rs/total?style=flat-square&logo=github&logoColor=white&label=Downloads&color=1A88FF" alt="agy-fast-rs total downloads"></a> <a href="https://github.com/PyModel/agy-fast-rs/releases/latest"><img src="https://img.shields.io/github/downloads/PyModel/agy-fast-rs/latest/total?style=flat-square&logo=github&logoColor=white&label=Latest%20Downloads&color=0EA5E9" alt="agy-fast-rs downloads of the latest release"></a> | [Changelog](https://github.com/PyModel/agy-fast-rs/blob/main/CHANGELOG.md) |
| `gemini-gateway` | <a href="https://github.com/PyModel/gemini-mcp/releases/latest"><img src="https://img.shields.io/github/v/release/PyModel/gemini-mcp?style=flat-square&logo=github&logoColor=white&label=Release&color=0F172A" alt="gemini-gateway latest release"></a> | <a href="https://github.com/PyModel/gemini-mcp/releases"><img src="https://img.shields.io/github/downloads/PyModel/gemini-mcp/total?style=flat-square&logo=github&logoColor=white&label=Downloads&color=1A88FF" alt="gemini-gateway total downloads"></a> | [Changelog](https://github.com/PyModel/gemini-mcp/blob/main/CHANGELOG.md) |
| `pythinker-code` | <a href="https://www.npmjs.com/package/@pymodel/pythinker-code"><img src="https://img.shields.io/npm/v/%40pymodel%2Fpythinker-code?style=flat-square&logo=npm&logoColor=white&label=npm&color=CB3837" alt="pythinker-code npm version"></a> | <a href="https://www.npmjs.com/package/@pymodel/pythinker-code"><img src="https://img.shields.io/npm/dt/%40pymodel%2Fpythinker-code?style=flat-square&logo=npm&logoColor=white&label=Downloads&color=1A88FF" alt="pythinker-code npm downloads"></a> | [Changelog](https://github.com/PyModel/pythinker-code/blob/main/apps/pythinker-code/CHANGELOG.md) |

Each product repository publishes its own releases and generates the formula update automatically. Flash also requires a maintainer to approve access to its private downloads for each release pull request.

### Testing private Flash releases

For maintainers, protect the `flash-releases` Actions environment with a required reviewer before adding its `FLASH_RELEASES_READ_TOKEN` secret. Use a fine-grained token restricted to **Contents: read** on `PyModel/flash-releases` only. Keep it out of repository and organization secrets. Leave `tap-tests` without release access.

Approve a job only after checking the current commit, the workflow and the generated formula diff. The same-repository branch must be `release/posrail-flash-vX.Y.Z` targeting `main`. The check compares the formula with the trusted base before Homebrew loads it. Only the version, four release asset IDs and their SHA-256 values may change. Update the generator and review any Ruby changes separately.

Both platforms run the full Homebrew formula test. The downloader uses Homebrew's token. The online audit uses a temporary curl configuration scoped to `api.github.com`. A missing credential or an unexpected package selection stops the release. Run `bash .github/scripts/test-flash-release.sh` locally to exercise the restrictions without any credentials.

## Update and uninstall

```sh
brew update
brew upgrade pymodel/tap/<formula>

brew uninstall pymodel/tap/<formula>
```

## Support

- **A tool does not work as expected:** open an issue in its repository: [agy-fast-rs](https://github.com/PyModel/agy-fast-rs/issues), [gemini-mcp](https://github.com/PyModel/gemini-mcp/issues), or [pythinker-code](https://github.com/PyModel/pythinker-code/issues).
- **A formula does not install:** open an issue [here](https://github.com/PyModel/homebrew-tap/issues) with the output of `brew config` and `brew install --verbose pymodel/tap/<formula>`.
- **You want to change a formula:** release workflows and scripts generate the files in `Formula/`, so the next release overwrites manual edits. Change the generator in the product repository.
