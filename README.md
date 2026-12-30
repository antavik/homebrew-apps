# homebrew-apps

Homebrew tap for antavik's applications.

## Apps

### Formulas

| App | Description | Platforms | Install |
|-----|-------------|-----------|---------|
| [dash-cli](https://github.com/antavik/dash-cli) | Search Dash documentation from the shell or as an MCP server | macOS, Linux | `brew install antavik/apps/dash-cli` |
| [ek-cli](https://github.com/antavik/ek-cli) | Manage macOS Calendar events and Reminders from scripts and AI agents | macOS 15 Sequoia or later | `brew install antavik/apps/ek-cli` |
| [glinet-cli](https://github.com/antavik/glinet-cli) | Command-line interface for GL.iNet routers | macOS, Linux | `brew install antavik/apps/glinet-cli` |

### Casks

| App | Description | Platforms | Install |
|-----|-------------|-----------|---------|
| [Leap Widget](https://github.com/antavik/Leap-widget) | Calendar month widget for the Desktop and Notification Center | macOS 14 Sonoma or later | `brew install --cask antavik/apps/leap-widget` |

Using the full name trusts only that formula or cask, not the whole tap.

## How it works

Each app's release process updates its own file in this tap, including the
version and SHA-256 checksums:

| File | Updated by | What a release rewrites |
|------|------------|-------------------------|
| `Formula/dash-cli.rb` | [release workflow](https://github.com/antavik/dash-cli/actions/workflows/release.yml) | Whole file |
| `Formula/glinet-cli.rb` | [release workflow](https://github.com/antavik/glinet-cli/actions/workflows/release.yml) | Whole file |
| `Formula/ek-cli.rb` | `dist.sh` in the ek-cli repository | `url`, `version` and `sha256` lines |
| `Casks/leap-widget.rb` | `scripts/release.sh` in the Leap-widget repository | `version` and `sha256` lines |

Do not edit the generated `dash-cli` and `glinet-cli` formulas by hand: changes
are overwritten on the next release. For `ek-cli` and `leap-widget`, the source
of truth is the copy in the app's repository. Make other changes there first,
then copy them to this tap by hand.
