# WhyChanged Homebrew Tap

This tap distributes the WhyChanged command line tool for macOS and Linux.

## Availability

WhyChanged 0.2.0 is available for macOS Apple Silicon and Intel, plus Linux
ARM64 and x86_64 with glibc 2.39 or newer. The formula uses the SHA-256 checksums
of the published release archives.

## Install

Install with the fully qualified tap name. Homebrew adds the tap and trusts
only this formula:

```sh
brew install TigerWorksOSS/tap/whychanged
```

Homebrew installs a precompiled binary; it does not build WhyChanged from
source.

## Upgrade

After a newer formula version is published, update Homebrew metadata and
upgrade WhyChanged:

```sh
brew update
brew upgrade whychanged
```

## Uninstall

Remove WhyChanged with:

```sh
brew uninstall whychanged
```

To remove the tap as well, run:

```sh
brew untap TigerWorksOSS/tap
```

## Supported architectures

The formula selects these release archives:

- macOS ARM64 (`aarch64-apple-darwin`, Apple Silicon)
- macOS x86_64 (`x86_64-apple-darwin`, Intel)
- Linux ARM64 (`aarch64-unknown-linux-gnu`, glibc 2.39 or newer)
- Linux x86_64 (`x86_64-unknown-linux-gnu`, glibc 2.39 or newer)

The glibc floor matches the Ubuntu 24.04 release runners. Older glibc
versions, Linux musl distributions, and other CPU architectures are not
covered by this formula. Windows artifacts are not distributed through this
tap.

For shell integration, project setup, and product documentation, see the
[WhyChanged README](https://github.com/TigerWorksOSS/whychanged#readme). The
release process and formula update steps are documented in the project's
[release guide](https://github.com/TigerWorksOSS/whychanged/blob/main/docs/releasing.md).

## Formula update automation

The [update workflow](.github/workflows/update.yml) checks for a newer stable
WhyChanged release daily at 06:43 UTC and can also be run manually from the
Actions tab on `main`. It verifies all four archives against their published
SHA-256 files before opening one formula PR per release. Maintainers can select
**Approve workflows to run** on the PR when GitHub prompts. The PR validation
checks fresh installs and, when the version changes, upgrades on all four
supported platforms. A maintainer reviews and merges the update.
