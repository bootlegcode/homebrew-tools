# Bootleg Homebrew tap

Install the [Bootleg CLI](https://github.com/bootlegcode/bootleg-cli):

```sh
brew install bootlegcode/tools/bootleg
bootleg --version
```

The formula installs the published binary on Apple Silicon, Intel macOS, and
x86-64 Linux, and installs `fzf` for interactive selection. If Homebrew asks you
to trust the formula, run `brew trust --formula bootlegcode/tools/bootleg` and
retry. To upgrade, run `brew update` followed by
`brew upgrade bootlegcode/tools/bootleg`.

## Updating the formula

The **Update Bootleg formula** workflow checks the latest stable CLI release
once a day. After a release is published, run `just update-homebrew` from the
CLI repository or select **Run workflow** in this tap's **Actions** tab to
check immediately. The workflow opens or updates a PR with the new binary URLs
and SHA-256 checksums. Merge the PR to make the upgrade available.

In this tap's **Settings → Actions → General → Workflow permissions**, enable
**Allow GitHub Actions to create and approve pull requests** for this to work.

If you need to prepare a PR by hand, run this from the tap root:

```sh
gh api repos/bootlegcode/bootleg-cli/releases/latest | python3 scripts/update-bootleg.py
```
