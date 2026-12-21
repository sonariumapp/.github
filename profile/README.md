<!-- generated from README.template.md by scripts/render-profile.sh; edit the template, not this file -->

<div align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/sonarium.svg" width="104" alt="Sonarium" />
  <h1>sonarium</h1>
  <p><strong>an android-first music player with native audio and lossless flac streaming. local files, downloads, playlists, lyrics, plugins.</strong></p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases"><img src="https://img.shields.io/badge/download-releases-d7263d" alt="download"></a>
    <a href="https://github.com/sonariumapp/sonarium"><img src="https://img.shields.io/badge/release-1.0.5-d7263d" alt="release"></a>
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

sonarium is an android-first music player with native audio and lossless flac streaming. local files, downloads, playlists, lyrics and plugins, built on the nuclear backend and api ecosystem.

- **native android audio:** a media3/exoplayer engine (the default on android) with a gapless queue window, native audio focus and transport, native dsp, plus the foreground media service for lock screen, notification, bluetooth/headset buttons and the widget. the webview player remains the fallback.
- **lossless streaming:** the built-in monochrome provider streams flac up to 24-bit / 96 khz, with the reported depth and sample rate shown in the stream picker. youtube, soundcloud and archive.org round out the providers.
- **built for phones:** android 8.1 through 17, arm64-v8a and armeabi-v7a in one apk, with queue and player updates isolated from playback ticks.
- **your music:** local files, offline downloads, playlists, lyrics and plugins.
- **1.0.5:** native media3 is the default engine with native dsp and live session restore, the local stream proxy requires a per-launch token, backup restore validates archives and migrations before reloading, plugin capabilities are enforced with legacy compatibility and `["none"]` default-deny, strict offline filters remote artwork, monochrome starts faster with challenge recovery and wrong-version reports, and the picker adds resolving/error/retry and cross-source search actions. 1.0.4 added next-track prefetch and cached candidates, a native stall watchdog that only fires when data stops, a clean install that selects monochrome, wrong-track and preview rejection, a low-ram mode, lan off by default, a sonarium theme and hide slop (ai music filter). 1.0.3 added long-session playback reliability, a themed cloudflare check, accurate source labels and cross-provider fallback. 1.0.2 added lossless monochrome streaming, spotify and apple music themes, performance mode, archive.org and the android 8.1 floor. 1.0.0 added encrypted local backups, a privacy dashboard, strict offline mode and a signed plugin registry with rollback.
- **nuclear backend:** uses the nuclear backend and api packages. no unrelated third-party services.
- **private by default:** no telemetry, no tracking, no accounts, no google play, no microtransactions. a generated host blocklist (easylist and easyprivacy via adnauseam's defaults) drops known ad and tracker requests, with provider allowlists.
- **hardened:** no in-app apk sideloading, no p2p or spotify sync server, scoped file access, and stream candidates validated before playback.
- **hifi aware:** replaygain, native dsp, dsp bypass, usb dac info and a 24-bit flac path. android still mixes the output, so this is not an exclusive bit-perfect path. native dsd is on the roadmap.
- **works with vpn/proxy:** built to work well on restricted networks.
- **android only:** desktop builds stay private and are not published.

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
