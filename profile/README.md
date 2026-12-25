<!-- generated from README.template.md by scripts/render-profile.sh; edit the template, not this file -->

<div align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/sonarium.svg" width="104" alt="Sonarium" />
  <h1>sonarium</h1>
  <p><strong>a private, android and desktop first music player with native audio and lossless FLAC streaming.</strong></p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases"><img src="https://img.shields.io/badge/download-releases-d7263d" alt="download"></a>
    <a href="https://github.com/sonariumapp/sonarium"><img src="https://img.shields.io/badge/release-1.0.6-d7263d" alt="release"></a>
    <a href="https://github.com/sonariumapp/sonarium/blob/dev/LICENSE"><img src="https://img.shields.io/badge/license-AGPL--3.0--only-7de3ff" alt="license"></a>
    <a href="https://sonariumapp.github.io/docs/"><img src="https://img.shields.io/badge/docs-sonariumapp.github.io-7de3ff" alt="docs"></a>
  </p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases">Download</a> ·
    <a href="https://sonariumapp.github.io">Website</a> ·
    <a href="https://sonariumapp.github.io/docs/">Docs</a> ·
    <a href="https://sonariumapp.github.io/changelog/">Changelog</a> ·
    <a href="https://github.com/sonariumapp/sonarium">Source</a>
  </p>
</div>

---

## what it is

sonarium is a private, android and desktop first music player with native Media3 playback, lossless FLAC streaming up to 24-bit/96 kHz (Monochrome, plus YouTube/SoundCloud/archive.org), local files, downloads, playlists, lyrics and plugins. No telemetry, accounts or Google Play; VPN/proxy-friendly; Android 8.1–17 on arm64 and armv7.

## screenshots

<p align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-now-playing-105.webp" width="180" alt="now playing in the sonarium theme" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-stream-picker-105.webp" width="180" alt="stream picker with cross-source search and wrong version action" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-album-105.webp" width="180" alt="album page with play all" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-dsp-105.webp" width="180" alt="audio settings with dsp and eq" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-settings-105.webp" width="180" alt="performance and hide slop settings" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-backup-105.webp" width="180" alt="privacy dashboard and encrypted backup" />
</p>

## projects

| repository | what it is |
| --- | --- |
| [sonarium](https://github.com/sonariumapp/sonarium) | the android app: playback, queue, local library, plugins, themes, jam, encrypted backups and offline mode |
| [sonarium-desktop](https://github.com/sonariumapp/sonarium-desktop) | private desktop work, built on nuclear desktop. not released |
| [sonarium-mobile-rpc](https://github.com/sonariumapp/sonarium-mobile-rpc) | android-only plugin and host contract for Discord Rich Presence and Fluxer/Stoat custom status |
| [sonarium-api-backend](https://github.com/sonariumapp/sonarium-api-backend) | private backend api: device auth, sync, catalog caches, lyrics translation and mobile rpc presence relay. not deployed |
| [sonarium-lyrics](https://github.com/sonariumapp/sonarium-lyrics) | lyrics rules, provider order, lrc parsing and the offline lyrics format shared with the app |
| [sonarium-patches](https://github.com/sonariumapp/sonarium-patches) | the fork delta and notes for turning nuclear mobile into sonarium |
| [sonarium-plugins](https://github.com/sonariumapp/sonarium-plugins) | the plugin registry the app reads: hash-pinned, signed, upstream sync |
| [sonarium-community-plugins](https://github.com/sonariumapp/sonarium-community-plugins) | community plugin submissions, template, code checks and packaging |
| [sonarium-themes](https://github.com/sonariumapp/sonarium-themes) | the curated theme registry the app reads |
| [sonarium-community-themes](https://github.com/sonariumapp/sonarium-community-themes) | community theme submissions with full-token and contrast checks |
| [site](https://github.com/sonariumapp/sonariumapp.github.io) | website, docs and changelog |

## install

- **GitCafe Releases:** [signed apk](https://git.cafe/sonariumapp/sonarium/releases)
- **GitHub mirror:** [releases](https://github.com/sonariumapp/sonarium/releases)
- **Obtainium:** add `https://github.com/sonariumapp/sonarium`.
- **Komi Store:** search `Sonarium` (indexed automatically from GitHub releases).
- **HoloMarket:** tagged releases are submitted for owner review.
- **Desktop:** not available yet. the port is in progress and has no download.

## desktop

The desktop port targets linux first, as the same app on Void, Gentoo, NixOS,
Debian, Ubuntu, Fedora, Arch, openSUSE and other current distros. It targets
native Wayland, X11 and XWayland, and does not depend on GNOME or KDE. Packaging
targets are AppImage, Flatpak, deb, rpm, Nix, AUR, Void and Gentoo.

The port is early and not released. There is no download and no release date.

## plugins and themes

the app reads only the curated registries:
[sonarium-plugins](https://github.com/sonariumapp/sonarium-plugins) and
[sonarium-themes](https://github.com/sonariumapp/sonarium-themes).

community work goes through
[sonarium-community-plugins](https://github.com/sonariumapp/sonarium-community-plugins)
and
[sonarium-community-themes](https://github.com/sonariumapp/sonarium-community-themes).

## forking nuclear mobile

the delta patch, fork notes and regeneration scripts live in
[sonarium-patches](https://github.com/sonariumapp/sonarium-patches)
([git.cafe](https://git.cafe/sonariumapp/sonarium-patches)). 1.0.0 shipped, so
that repo is archived: the patches stay readable, no new deltas are added.

## help wanted

sonarium is looking for more developers, testers and translators.

- **developers:** android/kotlin, rust/tauri for the desktop port, and react/typescript for the app and site
- **device testing:** run builds on real hardware and report issues with logs or screenshots
- **docs and translations:** improve the docs and translate the app across the 11 locales (including Hebrew and RTL)

read the [contributing guide](https://sonariumapp.github.io/docs/contributing/) before you start.

## credits

- [nuclear](https://github.com/nukeop/nuclear) backend and API by nukeop and contributors
- ivan/skye for [nuclear mobile](https://github.com/ivan-petrovich1/nuclear-mobile)
- media session lyrics extras by [Jecka](https://github.com/jecka22lr)
- 1.0.4 playback and monochrome bug review by [Jecka](https://github.com/jecka22lr)


## license

AGPL-3.0-only.
