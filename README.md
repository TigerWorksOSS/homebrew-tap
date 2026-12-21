# WhyChanged Homebrew Tap

This tap distributes the WhyChanged command line tool for macOS and Linux.

## Availability

The formula is staged with SHA-256 placeholders. It will be installable after
the first WhyChanged release publishes its platform archives and the formula is
updated with the real checksums from those release assets. No checksum should
be inferred or filled in before those artifacts exist.

## Install

After the formula has real release checksums, install with its fully
qualified tap name. Homebrew adds the tap and trusts only this formula:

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
