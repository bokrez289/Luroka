# Luroka 1.x — GPLv3 source recovery and distribution record

22 December 2026. This register identifies local release artifacts and recovered
sources. It does not certify store upload history, reproducibility or reinstatement under GPLv3 §8.

## Android release register

As of 22 December 2026, the maintainer reports that Google Play 1.4.3 is live
and Amazon DRM is disabled for Amazon Appstore build 5148.

| Artifact | Version and code | Source tag | SHA-256 |
|---|---|---|---|
| Google Play AAB | `1.4.3+2148` | `v1.4.3` | `3fbaf4ac9776b575f5ede35b21ee5c6e122d32beae98bfe8f27cd1a7be6fb021` |
| Sideload ARM32 APK | `1.4.3+4300` | `v1.4.3` | `5e8760d131ee8fca999833d0abe2932da3d7ccba6ddf7d4ed31198685e871a42` |
| Sideload ARM64 APK | `1.4.3+5300` | `v1.4.3` | `8a902f0b3879808250f0ea5c5b6675d9d2bfd78953f8d35ee83a9d2aac756a1b` |
| Amazon Appstore APK | `1.4.3+5148` | `v1.4.3-amazon-5148` | `4cc5ed0e56debaa3ee8044abde78500969b3bdd6ebc747c67e155741d167df27` |

The original [v1.4.3 tree](https://github.com/bokrez289/Luroka/tree/ddbf106164f3e77d2df2c3b0f12c9946811e66ce)
is unchanged. The Amazon APK embeds that base revision. The separate
[Amazon source tag](https://github.com/bokrez289/Luroka/tree/v1.4.3-amazon-5148)
records the recovered overlay at `6ca1a5c5e49b9821f838740f91d2452dac912f9d`,
not a revision embedded in the APK. Setting `AMAZON=1` selects the release
manifest overlay, excludes Cast, substitutes the billing stub and adds 3000
to the base code. The recovered tree has not been proven byte-identical by rebuilding.

## Native source

The source archive links below target the published
[December source release](https://github.com/bokrez289/Luroka/releases/tag/source-202612).
Download all three
archives and [SHA256SUMS.txt](https://github.com/bokrez289/Luroka/releases/download/source-202612/SHA256SUMS.txt)
into one directory and run `sha256sum -c SHA256SUMS.txt`.

[luroka-1.4.3-native-gpl-source.tar.gz](https://github.com/bokrez289/Luroka/releases/download/source-202612/luroka-1.4.3-native-gpl-source.tar.gz)
contains `SOURCES.txt`, an internal checksum list and:

- `mpv-build-582f6d6/` at `582f6d6e748a87a1536bf5cdad0af97b75725ffb`, including `versions.json`, `patches/` and `platforms/android/scripts/`.
- `upstream/mpv-41f6a645068483470267271e1d09966ca3b9f413.tar.gz`.
- `upstream/ffmpeg-894da5ca7d742e4429ffb2af534fcda0103ef593.tar.gz` and `upstream/ffmpeg-8.0.1.tar.xz` for the JNI header input.
- `upstream/libass-76cdb2bc174828aac74a458d38a0786cb7af922d.tar.gz` (libass build repository).

Use with [the native lockfile](../mpv-build.lock.json), [Android build configuration](../android/app/build.gradle.kts)
and [third-party notices](../THIRD_PARTY_NOTICES.md). These are selected pinned
inputs. They do not establish every transitive dependency, the exact Rust features
compiled into libdovi, or all modifications in the mpv binary marked `dirty`.

## Retired builds

Exact release commits for these two builds between 1.2.4 and 1.3.2 were not
preserved in available history. These are the best recoverable local snapshots,
not complete buildable trees or verified matches to distributed binaries.

- [1.2.9+2121 — sanitized source](https://github.com/bokrez289/Luroka/releases/download/source-202612/luroka-1.2.9-2121-source-sanitized.tar.gz):
  partial Dart recovery. Platform projects and build scripts are missing.
  External links were excluded rather than importing later files.
- [1.3.0+2123 — sanitized source](https://github.com/bokrez289/Luroka/releases/download/source-202612/luroka-1.3.0-2123-source-sanitized.tar.gz):
  Apple project and Dart source candidate; Android project missing.

Each archive includes `ARCHIVE_NOTE.txt` and `REMOVED_ASSETS.txt`. Artwork was
excluded to avoid redistributing third-party images. Builds may require replacement assets.

## Apple distribution

The maintainer confirms that App Store removal and TestFlight build expiration
are complete. Apple distribution of Luroka 1.x has permanently ceased. This is a maintainer statement,
not an independent verification of App Store Connect records.
