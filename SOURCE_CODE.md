# Finding the source for your build

In **Settings → About → Source Code & Licensing**, note the version, build
and revision. A pinned build links to its full commit in the
[Luroka repository](https://github.com/bokrez289/Luroka). TV users can scan
the displayed QR code. The GPL text is also available offline.

If the link says **Browse release sources**, it opens the
[release index](https://github.com/bokrez289/Luroka/releases), not a verified
match. Do not substitute the current branch for a historical build.
For a missing source reference, [open an issue](https://github.com/bokrez289/Luroka/issues)
with the platform, distribution channel, version and build number only.

For maintainers: keep the complete corresponding source, build scripts, pinned
inputs and required third-party source available at no charge. Link them
alongside the binaries and on distribution pages. Record the full commit,
version, build, artifact hashes and platform tools in the release notes.
Check anonymous access and rebuild from the published sources before distribution.
See [build instructions](BUILDING.md) and [component notices](THIRD_PARTY_NOTICES.md).
