<div align="center">
  <img src="recording-tech-logo.png" alt="Recording Tech" width="220">

  # SC220 Live

  **Console audio Windows yang fokus untuk Recording Tech SC220, audio karaoke, audio PC, OBS, dan TikTok Live Studio.**

  [![Rilis terbaru](https://img.shields.io/github/v/release/masarray/sc220-download?display_name=tag&sort=semver&label=rilis)](https://github.com/masarray/sc220-download/releases/latest)
  [![Windows 10/11](https://img.shields.io/badge/Windows-10%20%2F%2011%20x64-0078D6?logo=windows11&logoColor=white)](#persyaratan-sistem)
  [![GitHub Pages](https://github.com/masarray/sc220-download/actions/workflows/deploy-pages.yml/badge.svg)](https://github.com/masarray/sc220-download/actions/workflows/deploy-pages.yml)

  [Website](https://sc220.pages.dev/) · [Unduh](https://sc220.pages.dev/download/) · [Mulai](#cara-mulai) · [Dukungan](SUPPORT.md) · [English](README.md)
</div>

<p align="center">
  <a href="https://sc220.pages.dev/">
    <img src="assets/screenshot/Screenshot.webp" alt="Tampilan mixer Windows SC220 Live dengan input SC220, audio PC, DSP, meter, dan output streaming" width="960">
  </a>
</p>

*Screenshot native offline console v0.1.3 (1600 × 900), tanpa audio live atau FX eksternal aktif. [Dual Mono](assets/screenshot/SC220-Dual-Mono.webp) · [Provenance capture](assets/screenshot/provenance.json) · [CI](https://github.com/masarray/sc220-live/actions/runs/46822944536).*

## Apa itu SC220 Live?

SC220 Live adalah aplikasi audio native Windows yang menyatukan jalur live streaming ke dalam satu workspace yang jelas. Aplikasi ini menggabungkan audio dari **Recording Tech SC220** dan playback Windows, memprosesnya dengan **VST3 EQ, compressor dan reverb** serta Smart Enhancer eksternal opsional, menyediakan meter serta kontrol level, lalu mengirim hasil mix menuju aplikasi streaming melalui jalur audio Windows yang kompatibel.

SC220 Live ditujukan untuk kreator, pengguna karaoke, pengajar, musisi, reviewer, dan host live yang membutuhkan cara lebih mudah untuk menyiapkan audio bersih menuju **OBS Studio** atau **TikTok Live Studio**.

> [!IMPORTANT]
> Pusat distribusi resmi host AGPL-3.0-only. [Kode sumber aplikasi publik](https://github.com/masarray/sc220-live); corresponding source host dan sibling VST3 tersedia bersama rilis v0.1.3. Tanpa aktivasi, pembelian, atau kedaluwarsa.

## Rilis stabil saat ini

**SC220 Live v0.1.3** — diterbitkan **2 Desember 2026** untuk Windows 10/11 x64.

| Item | Rilis saat ini |
|---|---|
| Halaman download resmi | [sc220.pages.dev/download](https://sc220.pages.dev/download/) |
| Installer Windows | [SC220-Live-v0.1.3-Setup-win-x64.exe](https://github.com/masarray/sc220-download/releases/download/v0.1.3/SC220-Live-v0.1.3-Setup-win-x64.exe) |
| Ukuran installer | Lihat metadata asset pada [GitHub Release v0.1.3](https://github.com/masarray/sc220-download/releases/tag/v0.1.3) |
| Catatan rilis | [RELEASE_NOTES_v0.1.3.md](RELEASE_NOTES_v0.1.3.md) |
| Metadata machine-readable | [latest.json](latest.json) |
| GitHub Release | [v0.1.3](https://github.com/masarray/sc220-download/releases/tag/v0.1.3) |

### Yang baru di v0.1.3

Lihat [RELEASE_NOTES_v0.1.3.md](RELEASE_NOTES_v0.1.3.md) untuk perubahan, instalasi, dan detail integritas release terbaru.

## Kemampuan utama

- Mix mikrofon audio interface dan musik Windows/PC secara independen; ASIO/WASAPI, input stereo atau dual mono.
- Bentuk karakter suara dengan VST3 EQ, compressor dan reverb AGPL; Smart Enhancer memerlukan ArSonKuPik kompatibel terpisah.
- Enam slot insert VST3, peak/loudness meter input-output, AUX monitor independen (Program / Music Cue), dan session recovery.
- Menurunkan audio PC secara otomatis ketika host berbicara melalui fungsi ducking.
- Mengirim hasil akhir menuju OBS Studio atau TikTok Live Studio.
- Semua kontrol host tersedia tanpa aktivasi dan kedaluwarsa. Termasuk ArSonEQ, ArSonComp dan ArSonVerb.
- Menyediakan installer Windows versioned dengan SHA-256 dan manifest verifikasi.

Installer menyertakan Microsoft VC++ x64 Runtime terverifikasi dan VB-CABLE donationware opsional. Clean install/uninstall dan host smoke test ketiga sibling lulus; host telah diuji fisik oleh pemilik. Upgrade installer fisik dan instalasi driver opsional belum diverifikasi.

## Alur sinyal

```mermaid
flowchart LR
    A[Mikrofon / sumber line] --> B[Recording Tech SC220]
    K[Opsional karaoke processor] --> B
    C[Audio Windows / PC] --> D[SC220 Live]
    B --> D
    D --> E[VST3 FX + meter + ducking]
    E --> F[Output audio virtual]
    F --> G[OBS Studio / TikTok Live Studio]
```

SC220 Live **bukan** software kontrol Recording Tech KTV Pro K500. Penjelasan perbedaan karaoke processor, audio interface, dan mixer Windows tersedia pada [panduan KTV Pro K500](https://sc220.pages.dev/ktv-k500-karaoke-processor/).

## Verifikasi installer

SHA-256 installer saat ini:

```text
1883e9304ffb6bd05605f06b4524ceae5a28a71c6ea5dcec556cce53c3304167
```

Jalankan di Windows PowerShell:

```powershell
Get-FileHash .\SC220-Live-v0.1.3-Setup-win-x64.exe -Algorithm SHA256
```

Hasilnya harus sama persis dengan checksum yang dipublikasikan. Release juga menyediakan file `.sha256` dan manifest supply-chain.

> [!NOTE]
> Windows SmartScreen dapat menampilkan peringatan unknown publisher sampai sertifikat code-signing khusus aplikasi tersedia. Selalu unduh dari repository atau website resmi dan periksa SHA-256 bila ragu.

## Cara mulai

1. Buka [halaman download resmi SC220 Live](https://sc220.pages.dev/download/) dan unduh installer.
2. Verifikasi SHA-256 bila pemeriksaan integritas diperlukan.
3. Jalankan installer sebagai Administrator dan ikuti pemeriksaan prasyaratnya.
4. Pasang Standard VB-Audio VB-CABLE hanya bila jalur streaming Anda membutuhkannya.
5. Di SC220 Live, pilih input SC220 dan sumber playback Windows yang benar.
6. Pilih `CABLE Input` sebagai Stream Output bila menggunakan standard VB-CABLE.
7. Di OBS atau TikTok Live Studio pilih `CABLE Output` sebagai input audio.
8. Buat rekaman tes dan periksa level sebelum GO LIVE.

## Persyaratan sistem

- Windows 10 atau Windows 11, 64-bit.
- Recording Tech SC220 atau perangkat input audio Windows yang kompatibel.
- Perangkat playback Windows aktif untuk audio PC.
- OBS Studio, TikTok Live Studio, atau aplikasi lain yang menerima perangkat audio Windows.
- Opsional Standard VB-Audio VB-CABLE atau jalur audio virtual kompatibel lainnya.

## Isi repository

Repository publik ini memuat:

- Landing page produksi dan dokumentasi Indonesia/Inggris.
- Metadata rilis resmi dan catatan rilis pengguna.
- Installer versioned, checksum, dan manifest melalui GitHub Releases.
- Dokumentasi support, security, dan kontribusi publik.
- Otomasi deployment Cloudflare Pages dan GitHub Pages mirror.

Repository ini tidak memuat:

- Debug symbol (kode sumber aplikasi publik ditautkan di atas).
- Implementasi proprietary ArSonKuPik yang berlisensi terpisah (tidak dibundel).
- API credential, signing key, sertifikat, atau secret.
- Infrastruktur CI/CD dan release privat.

## Dukungan dan keamanan

- Baca [SUPPORT.md](SUPPORT.md) sebelum membuka issue.
- Gunakan formulir [bug report](https://github.com/masarray/sc220-download/issues/new?template=bug-report.yml) untuk masalah yang dapat direproduksi.
- Baca [SECURITY.md](SECURITY.md) sebelum melaporkan kerentanan.
- Perbaikan dokumentasi dan website publik mengikuti [CONTRIBUTING.md](CONTRIBUTING.md).

## Integritas rilis

Setiap rilis publik diharapkan dapat ditelusuri melalui:

1. GitHub Release dengan versi jelas.
2. Installer Windows dengan nama file stabil.
3. File checksum SHA-256.
4. Manifest machine-readable.
5. Catatan rilis publik.
6. Entry yang sesuai di `latest.json`.

Hindari installer repackaged dari situs berbagi file pihak ketiga.

## Merek dan nama produk

SC220 Live dikelola oleh MasArray / Recording Tech. Windows, OBS Studio, TikTok, VB-Audio, dan nama produk pihak ketiga lainnya merupakan milik pemegang hak masing-masing dan disebut hanya untuk kompatibilitas, identifikasi, serta edukasi teknis.

---

<div align="center">
  <strong>SC220 Live v0.1.3</strong><br>
  Routing bersih. Kontrol jelas. Siap siaran.
</div>
