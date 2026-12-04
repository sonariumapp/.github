<div align="center">
  <img src="https://raw.githubusercontent.com/sonariumapp/sonariumapp.github.io/main/sonarium.svg" width="104" alt="Sonarium" />
  <h1>sonarium</h1>
  <p><strong>A mobile first music player for Android. Local files, downloads, playlists, lyrics, plugins.</strong></p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases"><img src="https://img.shields.io/github/v/release/sonariumapp/sonarium?include_prereleases&label=release&color=d7263d" alt="release"></a>
    <a href="https://github.com/sonariumapp/sonarium/blob/master/LICENSE"><img src="https://img.shields.io/github/license/sonariumapp/sonarium?color=7de3ff" alt="license"></a>
    <a href="https://sonariumapp.github.io/docs/"><img src="https://img.shields.io/badge/docs-sonariumapp.github.io-7de3ff" alt="docs"></a>
    <a href="https://sonariumapp.github.io/changelog.html"><img src="https://img.shields.io/badge/changelog-latest-d7263d" alt="changelog"></a>
  </p>
  <p>
    <a href="https://github.com/sonariumapp/sonarium/releases">Download</a> ·
    <a href="https://sonariumapp.github.io">Website</a> ·
    <a href="https://sonariumapp.github.io/docs/">Docs</a> ·
    <a href="https://sonariumapp.github.io/changelog.html">Changelog</a>
  </p>
</div>

---

## what it is

sonarium is an android music player built on the nuclear backend and api ecosystem.

- **android-first playback:** a flat ui with a foreground media service for lock screen, notification, bluetooth/headset buttons and audio focus. audio plays through the webview so local eq and replaygain stay available.
- **built for phones:** designed for older and newer android devices, with queue and player updates isolated from playback ticks.
- **your music:** local files, offline downloads, playlists, lyrics and plugins.
- **nuclear backend:** uses the nuclear backend and api packages. no unrelated third-party services.
- **private by default:** no telemetry, no tracking, no accounts, no google play, no microtransactions. a small built-in host blocklist drops known ad and tracker requests.
- **hardened:** no in-app apk sideloading, no p2p or spotify sync server, scoped file access, and stream verification removed.
- **hifi aware:** replaygain for local files and downloads, a dsp bypass / external eq mode, and output device info for usb dacs. webview audio is still decoded and mixed by android, so this is not bit-perfect.
- **works with vpn/proxy:** built to work well on restricted networks.

## projects

| repository | what it is |
| --- | --- |
| [sonarium](https://github.com/sonariumapp/sonarium) | the android app: playback, queue, local library, plugins, themes, jam |
| [sonarium-plugins](https://github.com/sonariumapp/sonarium-plugins) | the plugin registry the app reads: mobile-only, hash-pinned, upstream sync |
| [sonarium-community-plugins](https://github.com/sonariumapp/sonarium-community-plugins) | community plugin submissions, template, code checks and packaging |
| [sonarium-themes](https://github.com/sonariumapp/sonarium-themes) | the curated theme registry the app reads, tuned for mobile |
| [sonarium-community-themes](https://github.com/sonariumapp/sonarium-community-themes) | community theme submissions with full-token and contrast checks |
| [theme-registry](https://github.com/sonariumapp/theme-registry) | mirror of the upstream theme registry |
| [sonariumapp.github.io](https://github.com/sonariumapp/sonariumapp.github.io) | website, docs and changelog |

## install

- **GitHub Releases:** [signed APK](https://github.com/sonariumapp/sonarium/releases)
- **Obtainium:** add `https://github.com/sonariumapp/sonarium` and enable pre-releases while the app is in beta.
- **F-Droid:** submission in progress.

## plugins and themes

the app reads only the curated registries:
[sonarium-plugins](https://github.com/sonariumapp/sonarium-plugins) and
[sonarium-themes](https://github.com/sonariumapp/sonarium-themes).

community work goes through
[sonarium-community-plugins](https://github.com/sonariumapp/sonarium-community-plugins)
and
[sonarium-community-themes](https://github.com/sonariumapp/sonarium-community-themes).
submissions are checked for manifest, permissions, forbidden native/browser
apis, esbuild output, package size and sha256; themes are checked for complete
light/dark tokens and wcag contrast. passing ci is not automatic acceptance.

## security and privacy

sonarium collects nothing it does not need for the action you requested. there
is no telemetry, analytics, crash reporting or account endpoint. network
requests go to the providers and plugins you enable, plus registry and update
checks. jam is paired per browser with a revocable token, and the api is
versioned under `/api/v1`.

report a security issue privately via the repository security policy rather
than a public issue.

## contributing

- bug reports and feature requests: open an issue on the app repo.
- plugins and themes: use the community repos above; start with the template
  and run the checks before opening a PR.
- each repo's `AGENTS.md` applies. no ai-agent contributions from new
  contributors, no vibecoded PRs, and no pushes or releases without explicit
  maintainer permission.

## license

free and open source. the app is agpl-3.0-only; each plugin, theme and registry
keeps the license stated in its own repo.
