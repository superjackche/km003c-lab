# Contributing

Open bugs and pull requests on [GitHub](https://github.com/superjackche/km003c-lab). Include the OS, device model and firmware, steps to reproduce, and a small recording if it is safe to share. The maintainer integrates reviewed changes into [Forgejo](https://git.wenhaoche.com/jack/km003c-lab), then syncs the verified commit to GitHub.

## Development

- Run `./script/check.sh` for formatting and all workspace tests. These tests run on the repository-scoped Linux runner. Hardware-only tests are ignored by the ordinary suite.
- On macOS, run `./script/build_and_run.sh`. Set `CARGO_TARGET_DIR` to an alternate volume if you need to move build output. Set `KM003C_MAC_BINARY` to an already-built Mach-O binary to package and run it without compiling locally.
- Keep USB packet handling in the upstream library. Put desktop UI changes in the egui application. Preserve the upstream preference and recording formats when changing the interface.
- The included font is a regular-weight subset of [Noto Sans SC](https://github.com/google/fonts/tree/main/ofl/notosanssc), renamed KM003C Lab Sans. When adding Chinese labels, include their new glyphs in that subset and retain the OFL notice.

## Releases

Update `VERSION`, get a passing Forgejo run for the release commit, then build the native Mac binary and package it with `./script/package_macos.sh path/to/km003c-egui`. Verify the archive and its checksum and test connection, capture, and export on a real meter. Publish the archive and checksum to Forgejo first. Then run `./script/publish_github.sh vX.Y.Z RELEASE_NOTES` from an authenticated maintainer checkout. The script checks the local archive, requires the exact main commit and tag to exist on Forgejo, and publishes those references without forcing them. GitHub Actions are disabled for this repository.
