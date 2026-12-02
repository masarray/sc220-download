<div align="center">
  <img src="recording-tech-logo.png" alt="Recording Tech" width="220">

  # SC220 Live

  **A focused Windows audio console for Recording Tech SC220, karaoke audio, PC playback, OBS, and TikTok Live Studio.**

  [![Latest release](https://img.shields.io/github/v/release/masarray/sc220-download?display_name=tag&sort=semver&label=release)](https://github.com/masarray/sc220-download/releases/latest)
  [![Windows 10/11](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078D6?logo=windows11&logoColor=white)](#system-requirements)
  [![GitHub Pages](https://github.com/masarray/sc220-download/actions/workflows/deploy-pages.yml/badge.svg)](https://github.com/masarray/sc220-download/actions/workflows/deploy-pages.yml)
  [![Official distribution](https://img.shields.io/badge/distribution-official-2ea44f)](#repository-scope)

  [Website](https://sc220.pages.dev/) · [Download](https://sc220.pages.dev/en/download/) · [Setup](#quick-start) · [Support](SUPPORT.md) · [Bahasa Indonesia](README.id.md)
</div>

<p align="center">
  <a href="https://sc220.pages.dev/">
    <img src="assets/screenshot/Screenshot.webp" alt="SC220 Live Windows mixer interface with SC220 input, PC audio, DSP, meters, and streaming output" width="960">
  </a>
</p>

*Actual native offline screenshot of the v0.1.3 console (1600 × 900), with no live audio or loaded external FX. [Dual Mono](assets/screenshot/SC220-Dual-Mono.webp) · [Capture provenance](assets/screenshot/provenance.json) · [CI](https://github.com/masarray/sc220-live/actions/runs/46822944536).*

## What is SC220 Live?

SC220 Live is a native Windows audio application that brings a practical live-streaming signal path into one clear workspace. It combines audio from **Recording Tech SC220** and Windows playback, applies **optional external Smart Enhancer** processing, provides metering and level control, and sends the finished programme to streaming software through a compatible Windows audio route.

It is intended for creators, karaoke users, educators, musicians, reviewers, and live hosts who want a simpler way to prepare clean audio for **OBS Studio** or **TikTok Live Studio**.

> [!IMPORTANT]
> Official distribution of the AGPL-3.0-only host. [Public application source](https://github.com/masarray/sc220-live); exact corresponding source and separately licensed sibling VST3 sources accompany release v0.1.3. No activation, purchase or expiry.

## Current stable release

**SC220 Live v0.1.3** — published **December 2, 2026** for Windows 10/11 x64.

| Item | Current release |
|---|---|
| Official download page | [sc220.pages.dev/en/download](https://sc220.pages.dev/en/download/) |
| Windows installer | [SC220-Live-v0.1.3-Setup-win-x64.exe](https://github.com/masarray/sc220-download/releases/download/v0.1.3/SC220-Live-v0.1.3-Setup-win-x64.exe) |
| Installer size | See asset metadata on [GitHub Release v0.1.3](https://github.com/masarray/sc220-download/releases/tag/v0.1.3) |
| Release notes | [RELEASE_NOTES_v0.1.3.md](RELEASE_NOTES_v0.1.3.md) |
| Machine-readable metadata | [latest.json](latest.json) |
| GitHub Release | [v0.1.3](https://github.com/masarray/sc220-download/releases/tag/v0.1.3) |

### What changed in v0.1.3

See [RELEASE_NOTES_v0.1.3.md](RELEASE_NOTES_v0.1.3.md) for the latest changes, installation notes, and release-integrity details.

## Core capabilities

- Mix audio-interface microphone and Windows/PC music independently; ASIO/WASAPI, stereo or dual-mono input.
- Shape sound with bundled AGPL VST3 EQ, compressor and reverb; Smart Enhancer needs a separately installed compatible ArSonKuPik.
- Six VST3 insert slots, input/output peak and loudness metering, independent AUX monitor (Program / Music Cue), and session recovery.
- Apply automatic ducking so PC audio lowers while the host speaks.
- Route the finished mix to OBS Studio or TikTok Live Studio.
- Use all host controls without activation or expiry. Includes ArSonEQ, ArSonComp and ArSonVerb.
- Download versioned Windows installers with SHA-256 verification and manifest files.

The installer includes the verified Microsoft VC++ x64 runtime and optional VB-CABLE donationware. Clean install/uninstall and all three sibling host smoke tests passed; owner tested the host physically. Physical installer upgrade and optional driver installation remain unverified.

## Signal flow

```mermaid
flowchart LR
    A[Microphone / line source] --> B[Recording Tech SC220]
    K[Optional karaoke processor] --> B
    C[Windows / PC audio] --> D[SC220 Live]
    B --> D
    D --> E[VST3 FX + meters + ducking]
    E --> F[Virtual audio output]
    F --> G[OBS Studio / TikTok Live Studio]
```

SC220 Live is **not** control software for Recording Tech KTV Pro K500. For a clear explanation of how a karaoke processor, audio interface, and Windows mixer differ, see the [KTV Pro K500 karaoke processor guide](https://sc220.pages.dev/en/ktv-k500-karaoke-processor/).

## Verify the installer

Current installer SHA-256:

```text
1883e9304ffb6bd05605f06b4524ceae5a28a71c6ea5dcec556cce53c3304167
```

On Windows PowerShell:

```powershell
Get-FileHash .\SC220-Live-v0.1.3-Setup-win-x64.exe -Algorithm SHA256
```

The result must match the published checksum exactly. Release assets also include a `.sha256` file and a supply-chain manifest.

> [!NOTE]
> Windows SmartScreen may show an unknown-publisher warning until a dedicated application code-signing certificate is deployed. Always download from this repository or the official website and verify SHA-256 if you are unsure.

## Quick start

1. Open the [official SC220 Live download page](https://sc220.pages.dev/en/download/) and download the installer.
2. Verify the SHA-256 checksum when integrity verification is required.
3. Run the installer as Administrator and follow its prerequisite checks.
4. Install Standard VB-Audio VB-CABLE only when your streaming route requires it.
5. In SC220 Live, select the correct SC220 input and Windows playback source.
6. Select `CABLE Input` as Stream Output when using standard VB-CABLE.
7. In OBS or TikTok Live Studio, select `CABLE Output` as the audio input.
8. Make a test recording and confirm levels before going live.

## System requirements

- Windows 10 or Windows 11, 64-bit.
- Recording Tech SC220 or another compatible Windows audio input device.
- A working Windows playback device for PC audio.
- OBS Studio, TikTok Live Studio, or another application that accepts Windows audio devices.
- Optional Standard VB-Audio VB-CABLE or an equivalent compatible virtual audio route.

## Repository scope

This public repository contains:

- Production landing pages and English/Indonesian documentation.
- Official release metadata and user-facing release notes.
- Versioned installer assets, checksums, and manifests through GitHub Releases.
- Public support, security, and contribution documentation.
- Cloudflare Pages deployment automation plus a GitHub Pages mirror.

It does **not** contain:

- Debug symbols (public application source is linked above).
- Separately licensed proprietary ArSonKuPik implementation (not bundled).
- API credentials, signing keys, certificates, or secrets.
- Private CI/CD and release infrastructure.

## Support and security

- Read [SUPPORT.md](SUPPORT.md) before opening an issue.
- Use the structured [bug report](https://github.com/masarray/sc220-download/issues/new?template=bug-report.yml) for reproducible problems.
- Read [SECURITY.md](SECURITY.md) before reporting a vulnerability.
- Documentation and public-site improvements may follow [CONTRIBUTING.md](CONTRIBUTING.md).

## Release integrity

Every public release is expected to be traceable through:

1. A versioned GitHub Release.
2. A Windows installer with a stable filename.
3. A SHA-256 checksum file.
4. A machine-readable manifest.
5. Public release notes.
6. A matching entry in `latest.json`.

Do not download repackaged installers from third-party file-sharing sites.

## Trademarks and product names

SC220 Live is maintained by MasArray / Recording Tech. Windows, OBS Studio, TikTok, VB-Audio, and other third-party product names belong to their respective owners and are referenced only for compatibility, identification, and technical education.

---

<div align="center">
  <strong>SC220 Live v0.1.3</strong><br>
  Clean routing. Clear controls. Ready for broadcast.
</div>
