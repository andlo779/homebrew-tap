# homebrew-tap

Homebrew formulas for my command-line tools. Works on macOS and Linux.

```sh
brew install andlo779/tap/<name>
```

## Tools

| Formula | |
|---|---|
| [inputoutput](https://github.com/andlo779/inputoutput) | Terminal chat client for OpenAI-compatible AI models |

```sh
brew install andlo779/tap/inputoutput
brew upgrade inputoutput   # after a new release
```

## Updating a formula for a new release

1. In `Formula/<name>.rb`, set `version` and the version in each `url`.
2. Replace each `sha256` with the value from the matching `.sha256` file of
   the release.
3. Check it:
   ```sh
   brew update && brew upgrade <name>   # or install it first
   brew test <name>
   brew audit --strict andlo779/tap/<name>
   ```
