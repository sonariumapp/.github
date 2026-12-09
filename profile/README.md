<!-- generated from README.template.md by scripts/render-profile.sh; edit the template, not this file -->

<div align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/sonarium.svg" width="104" alt="Sonarium" />
  <h1>sonarium</h1>
  <p><strong>a mobile and desktop first music player. local files, downloads, playlists, lyrics, plugins.</strong></p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases"><img src="https://img.shields.io/badge/download-git.cafe-d7263d" alt="download"></a>
    <a href="https://github.com/sonariumapp/sonarium"><img src="https://img.shields.io/badge/release-1.0.0-d7263d" alt="release"></a>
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

sonarium is a mobile and desktop first music player. local files, downloads, playlists, lyrics, plugins. built on the nuclear backend and api ecosystem, with a desktop port in progress.

- **android-first playback:** a flat ui with a foreground media service for lock screen, notification, bluetooth/headset buttons and audio focus. audio plays through the webview so local eq and replaygain stay available.
- **built for phones:** arm64-v8a and armeabi-v7a in one apk, designed for older and newer android devices, with queue and player updates isolated from playback ticks.
- **your music:** local files, offline downloads, playlists, lyrics and plugins.
- **1.0.0:** encrypted local backups, a privacy dashboard, strict offline mode, a signed plugin registry with rollback, a native media3 queue and release checksums with build provenance.
- **nuclear backend:** uses the nuclear backend and api packages. no unrelated third-party services.
- **private by default:** no telemetry, no tracking, no accounts, no google play, no microtransactions. a generated host blocklist (easylist and easyprivacy via adnauseam's defaults) drops known ad and tracker requests, with provider allowlists.
- **hardened:** no in-app apk sideloading, no p2p or spotify sync server, scoped file access, and stream candidates validated before playback.
- **hifi aware:** replaygain for local files and downloads, a dsp bypass / external eq mode, and output device info for usb dacs. webview audio is still decoded and mixed by android, so this is not bit-perfect. native dsd is on the roadmap.
- **works with vpn/proxy:** built to work well on restricted networks.
- **desktop in progress:** a linux-first desktop port is in the `sonarium-desktop` repo. not released yet.

## screenshots

<p align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-home.png" width="180" alt="home" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-playlist.png" width="180" alt="playlist with custom cover" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-downloads.png" width="180" alt="offline downloads" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-now-playing.png" width="180" alt="now playing" />
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/assets/screen-album.png" width="180" alt="album" />
</p>

## projects

| repository | what it is |
| --- | --- |
| [sonarium](https://github.com/sonariumapp/sonarium) | the android app: playback, queue, local library, plugins, themes, jam, encrypted backups and offline mode |
| [sonarium-desktop](https://github.com/sonariumapp/sonarium-desktop) | the desktop port in progress, built on nuclear desktop. private, not released |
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
([git.cafe](https://git.cafe/sonariumapp/sonarium-patches)).

work on a new branch, not on `main`, and keep a clean checkout or backup. the
repo is archived once 1.0.0 ships.

## credits

- [nuclear](https://github.com/nukeop/nuclear) backend and API by nukeop and contributors
- ivan/skye for [nuclear mobile](https://github.com/ivan-petrovich1/nuclear-mobile)
- media session lyrics extras by [Jecka](https://github.com/jecka22lr)


## license

AGPL-3.0-only.
