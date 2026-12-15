# homebrew-tap

Homebrew packages for Work and difu.

## Work Preview

Install Work on an Apple silicon Mac running macOS 13 or later.

```sh
brew install --cask opencx-labs/tap/work@alpha
```

If Homebrew asks for trust, review [the Work cask](Casks/work@alpha.rb).
To trust only this cask, run `brew trust --cask opencx-labs/tap/work@alpha`
and retry the install.

Use `work@alpha` in place of the retired `catamorphic@alpha` cask.

## difu

```sh
brew install opencx-labs/tap/difu
```

Homebrew adds this tap automatically and installs a prebuilt difu binary for
macOS or Linux (Intel/AMD or ARM64). No Rust installation is required.

Git, GitHub CLI (`gh`), and Codex CLI must already be installed and on your `PATH`.
The difu package does not install or bundle these tools. Authenticate if needed:

```sh
gh auth login
codex login
difu
```

See [difu's documentation](https://github.com/opencx-labs/difu#readme) for controls,
requirements, and worktree behavior.
