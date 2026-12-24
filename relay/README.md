<!-- SPDX-License-Identifier: MIT -->
<!-- Copyright (C) 2026 Aditya Salunkhe -->

# Relay lokal VimeDroid

HP di vimedroid.dev menjangkau internet melalui server Wisp (TCP dan UDP lewat satu WebSocket). VimeDroid menjalankan satu server di Finlandia; folder ini adalah server yang bisa kamu jalankan di komputermu sendiri, supaya lalu lintas HP lewat koneksimu sendiri. Panduan relay di halaman memberi perintah satu baris:

```
curl -fsSL https://vimedroid.dev/relay.sh | sh        # macOS, Linux
irm https://vimedroid.dev/relay.ps1 | iex             # Windows (PowerShell 5.1 atau lebih baru)
```

- `relay.sh`, `relay.ps1`: skrip yang disajikan situs di `/relay.sh` dan `/relay.ps1`. Masing-masing memilih program untuk komputer ini, mengambilnya dari `https://vimedroid.dev/relay/` ke `~/.vimedroid-relay` hanya bila folder itu belum memegangnya, memeriksa SHA-256-nya dengan yang disematkan skrip, dan menjalankannya. Skrip hanya butuh curl atau PowerShell: tanpa Python, tanpa hak administrator, tanpa apa pun di luar foldernya.
- `vimedroid-relay` (berkas-berkas Go di sini, modul `wasmdroid-relay`): server Wisp v1 hanya di 127.0.0.1 (port 6001, atau `WASMDROID_RELAY_PORT` melalui skrip). Server hanya menerima WebSocket dari origin halaman (`https://vimedroid.dev`, atau `WASMDROID_RELAY_ORIGIN`), dan menolak koneksi ke komputer ini, ke jaringannya, dan ke rentang alamat khusus (loopback, privat, link-local, unique local, 100.64.0.0/10, multicast, reserved, dokumentasi, 6to4; alamat IPv4 di dalam alamat IPv4-mapped dan NAT64), yang diperiksa setelah pencarian nama pada alamat yang dihubungi. Server tidak menulis log, mencetak tautan halaman sekali saat mendengarkan, dan berhenti saat Ctrl+C. Di terminal, server menampilkan banner (maskot, wordmark, dan baris-baris itu dalam kotak); dengan `NO_COLOR`, `TERM=dumb`, atau keluarannya di pipe atau berkas, server mencetak baris biasa. Begitu juga di terminal yang lebih sempit dari 73 kolom dan di konsol Windows di luar Windows Terminal; di bawah 107 kolom banner tidak punya maskot.
- adb: program ini juga membiarkan adb di komputer ini (termasuk dari Android Studio) menjangkau HP di tab browser. Dengan adb diizinkan di panel Debug halaman, tab membuka WebSocket kedua, di `/adb/` (protokol `wasmdroid-adb.1`, hanya dari origin halaman), dan menawarkan nomor HP n (0 sampai 7, satu per tab); selama tab menawarkan, program mendengarkan di port 127.0.0.1 15555 + 2n (`-adb-port` mengatur HP 0; HP lain mengikutinya), jadi `adb connect 127.0.0.1:15555` menjangkau HP 0. Tidak ada yang mendengarkan sebelum tab menawarkan HP-nya, dan port menutup saat tab menariknya atau menutup. Satu klien adb per HP dalam satu waktu; HP yang dipegang tab lain, atau port yang dipakai, dijawab sibuk. Paling banyak 1 MiB per koneksi diteruskan ke tab sebelum tab memastikan sudah meneruskan byte-byte itu ke HP. Klien adb yang membiarkan 1 MiB byte HP tidak dibaca selama 5 detik, atau 16 MiB sama sekali, ditutup.
- Agen AI: `-agent-open` (atau `WASMDROID_AGENT=open` untuk relay.sh dan relay.ps1) membiarkan agen AI di komputer ini membuka HP di tab baru browser default kamu (`WASMDROID_BROWSER` menyebut yang lain: nama aplikasi di macOS, atau program yang menerima alamat). Relay menulis `agent-<port>.token` (32 byte acak dalam hex, mode 0600) ke foldernya saat mulai dan menghapusnya saat berhenti; program agen (`vimedroid-relay mcp`, diatur oleh agent.sh atau agent.ps1) membutuhkannya untuk `/agent/open` (tanpa header Origin, Host 127.0.0.1, `Authorization: Bearer`). Setiap tab yang dibuka check-in di `/agent/` (protokol `wasmdroid-agent.1`, hanya dari origin halaman) dengan id sekali pakai yang hidup dua menit. Bila relay berjalan di port selain 6001, atur `WASMDROID_RELAY_PORT` ke port itu saat menjalankan agent.sh atau agent.ps1, supaya entri agen menjangkaunya. Relay tidak menulis apa pun lagi ke disk.
- `build.sh`: build enam program yang diambil skrip, dan `SHA256SUMS`-nya.
- `scripts.test.mjs`: pemeriksaan skrip (Node, tanpa dependensi); `go test ./...`: programnya.

> **Catatan penamaan:** nama biner program (`wasmdroid-relay-*`) dan pin SHA-256 di `relay.sh`/`relay.ps1` masih memakai nama lama, karena harus cocok dengan biner yang sudah di-build. Pesan dan dokumentasi program sudah memakai nama VimeDroid. Nama biner akan ikut berubah saat relay di-build ulang (lihat [Build](#build)).

## Build

Dengan Go 1.26.4 (`build.sh` meminta tepat versi itu, supaya byte-nya cocok):

```
relay/build.sh /path/di/luar/repo
```

Perintah itu menulis `wasmdroid-relay-{darwin,linux}-{amd64,arm64}`, `wasmdroid-relay-windows-{amd64,arm64}.exe` dan `SHA256SUMS`. Build bersifat reproducible: tanpa cgo, tanpa path berkas, tanpa build id dan tanpa stempel version-control di dalam program, jadi sumber dan Go yang sama menghasilkan byte yang sama. Setelah ada perubahan pada program, tempel `SHA256SUMS` yang baru ke kedua skrip (`SUMS` di relay.sh, `$Sums` di relay.ps1). Perakitan situs (`site/build-site.sh`, `RELAY_BIN_DIR`) menolak program yang jumlahnya berbeda dari pin skrip.

## Periksa SHA-256

Bangun sendiri dan bandingkan `SHA256SUMS` kamu dengan baris di `relay.sh` (atau `relay.ps1`), atau periksa apa yang disajikan situs, misalnya di Mac dengan Apple silicon:

```
curl -fsSL https://vimedroid.dev/relay/wasmdroid-relay-darwin-arm64 | shasum -a 256
```

## Tes

```
cd relay && go test ./...
UNKERNEL_DIR=<tree unkernel> RELAY_BIN_DIR=<folder build.sh> node --test relay/scripts.test.mjs
```

## Lisensi

MIT. Program-program ini juga membawa pustaka standar Go (BSD-3-Clause) dan [github.com/coder/websocket](https://github.com/coder/websocket) (ISC); `LICENSES.md` berisi ketiga teks itu, dan `vimedroid-relay -licenses` mencetaknya.
