# homebrew-tap

Official Homebrew tap for [`ast-codemap`](https://github.com/jmclaughlin724/ast-codemap) (installs the `codemap` CLI & stdio MCP server) and [`oxcgen`](https://jmclaughlin724.github.io/oxcgen/).

## Install

```bash
brew install jmclaughlin724/tap/ast-codemap
brew install jmclaughlin724/tap/oxcgen
```

*(Alias: `brew install jmclaughlin724/tap/codemap` also resolves to `ast-codemap`.)*

## Upgrade

```bash
brew update && brew upgrade ast-codemap oxcgen
```

## Verify

```bash
codemap --version
oxcgen --version
```

## How the oxcgen formula stays current

`oxcgen` ships its native binaries as npm packages, so `Formula/oxcgen.rb` downloads them from the npm registry. `bin/oxcgen-formula [version]` writes the formula for an npm version (the latest by default): it reads the platform packages that `oxcgen`'s `optionalDependencies` pin, checks each tarball against npm's `integrity` hash, and records its SHA-256. The `oxcgen update` workflow runs it daily, installs, tests and audits the new formula on macOS and Linux, and commits it only when all of that passes. `brew bump` cannot do this, because it rewrites one top-level `url` and the formula has one per platform.

## Links

- **Repository:** https://github.com/jmclaughlin724/ast-codemap
- **Documentation:** https://jmclaughlin724.github.io/ast-codemap
- **Releases:** https://github.com/jmclaughlin724/ast-codemap/releases
- **oxcgen documentation:** https://jmclaughlin724.github.io/oxcgen/
