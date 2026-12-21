# chrismessina/homebrew-tap

Homebrew formulae by [Chris Messina](https://github.com/chrismessina).

| Formula | What it does |
| --- | --- |
| `rx` | [raycast-harness](https://github.com/chrismessina/raycast-harness): checks for building and shipping Raycast extensions |

```bash
brew install chrismessina/tap/rx
brew upgrade rx
```

`rx` runs on Homebrew's Node, so switching Node versions with nvm doesn't affect it.

## Updates

[`rx.yml`](.github/workflows/rx.yml) checks npm every six hours. It installs and tests a new version on a clean Mac before committing it here. To update right after a release:

```bash
gh workflow run rx.yml -R chrismessina/homebrew-tap
```
