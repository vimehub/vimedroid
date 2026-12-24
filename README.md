<h1 align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/vimedroid-header-dark.svg">
    <img src="docs/vimedroid-header-light.svg" width="549" alt="VimeDroid">
  </picture>
</h1>

VimeDroid adalah proyek open-source independen. Proyek ini tidak berafiliasi, didukung, atau disponsori oleh Google LLC, proyek LineageOS, atau microG. Android dan Google Play adalah merek dagang Google LLC. Lihat [Legal](https://vimedroid.dev/legal).

Untuk maskot VimeDroid, yang dimodelkan dari robot Android: robot Android direproduksi atau dimodifikasi dari karya yang dibuat dan dibagikan oleh Google dan digunakan sesuai ketentuan dalam [Lisensi Creative Commons 3.0 Attribution](https://creativecommons.org/licenses/by/3.0/).

Android 15, 16 dan 17 (LineageOS 22.2, 23.2 dan 24) berjalan sepenuhnya di tab browser: https://vimedroid.dev

> **Catatan:** VimeDroid adalah versi mandiri (standalone) dari [wasmdroid](https://github.com/Aditya1404Sal/wasmdroid) oleh Aditya Salunkhe (lisensi MIT). Fitur-fiturnya sama; nama, tampilan, dan bahasa antarmuka diubah ke VimeDroid / Bahasa Indonesia. Domain publik `vimedroid.dev` masih perlu didaftarkan dan dikonfigurasi saat deploy (lihat [Build dan deploy](#build-dan-deploy-garis-besar)).

## Baru di v11

<p align="center"><img src="docs/wasmdroid-v11.png" width="74%" alt="VimeDroid v11 sudah rilis: Debug dan adb, log crash, beberapa HP, LAN di browser, simpanan bernama, ID baru, preset perangkat dan berkas status, di samping maskot yang mengedip"></p>

- **Debug di samping HP:** crash aplikasi kamu saat terjadi, log live satu aplikasi, dan layar HP, bahasa, zona waktu, lokasi, dan kecepatan jaringan.
- **adb dan Android Studio** di HP, melalui relay yang kamu jalankan di komputermu sendiri.
- **Beberapa HP,** satu per tab. HP-HP dalam satu browser berbagi jaringan lokal.
- **HP tersimpan dengan nama:** laci di samping HP menampilkan semua HP yang tersimpan di browser ini, kapan disimpan, dan pengaturannya.
- **ID baru:** setiap HP baru mendapat ID-nya sendiri.
- **Unduh status:** sekali klik menyimpan pengaturan HP, crash aplikasi kamu, dan log terbarunya sebagai satu berkas teks.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/page-dark.png">
    <img src="docs/screenshots/page-light.png" width="74%" alt="vimedroid.dev di komputer: layar beranda Android di panggung, dengan kontrol dan pengaturan di sampingnya">
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/phone.png">
    <img src="docs/screenshots/phone-light.png" width="21%" alt="Halaman di jendela seukuran HP: HP di atas, kontrolnya dalam dua baris di bawahnya">
  </picture>
</p>
<p align="center"><sub>Di komputer dan di jendela seukuran HP, gelap atau terang mengikuti tema GitHub kamu</sub></p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/apps.png">
    <img src="docs/screenshots/apps-light.png" width="49%" alt="Laci aplikasi Android di HP: aplikasi-aplikasi bawaannya">
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/aurora.png">
    <img src="docs/screenshots/aurora-light.png" width="49%" alt="Aurora Store di HP, di layar beranda setelah login anonim">
  </picture>
</p>
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/fennec.png">
    <img src="docs/screenshots/fennec-light.png" width="49%" alt="Fennec di HP menampilkan artikel Android di Wikipedia, dengan relay Pribadi dipilih di bawah Internet">
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/files.png">
    <img src="docs/screenshots/files-light.png" width="49%" alt="Tambah berkas: portal di samping HP mengirim berkas 300 MB ke folder Download HP">
  </picture>
</p>
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/terminal.png">
    <img src="docs/screenshots/terminal-light.png" width="49%" alt="Terminal root di samping HP: uname -a, Android 17, arm64-v8a dan 4 CPU">
  </picture>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/screenshots/relay-guide.png">
    <img src="docs/screenshots/relay-guide-light.png" width="49%" alt="Panduan relay pribadi: buka terminal, jalankan satu perintah, lalu Pakai relay saya">
  </picture>
</p>
<p align="center"><sub>Laci aplikasi · Aurora Store · Situs web di Fennec melalui relay pribadi · Tambah berkas · terminal root · panduan relay pribadi</sub></p>

Dibangun di atas [unkernel](https://github.com/pithings/unkernel) oleh Pooya Parsa (@pi0): kernel Linux yang dikompilasi ke
WebAssembly. Port Android-nya ada di fork dalam `./unkernel` (branch `wasmdroid/v3`).

## Yang bisa kamu lakukan

### Jalankan HP

- Pilih Android 15, 16 atau 17, lalu jalankan di tab: HP siap disentuh sekitar 2,6 detik setelah Start.
- Setiap versi menyimpan HP dan datanya sendiri. Simpan dan ganti akan menyimpan HP kamu, lalu membuka versi lain; HP itu mendapat berkas versi tersebut selagi menyimpan. HP yang dibagikan atau berkas HP dibuka di versinya sendiri.
- Pakai HP di panggung dengan kontrol di sampingnya. Pengaturan ada dua kelompok: HP (CPU 4 atau 8, Layar 1080p atau 1440p, Tema Otomatis, Gelap atau Terang) dan Internet (relay VimeDroid atau relay pribadi). Android 15 dan 16 mulai dari satu HP tersimpan, 1440p dengan 4 CPU; Android 17 punya HP tersimpan untuk kedua layar dan kedua jumlah CPU.

### Aplikasi dan berkas

- Masuk dengan akun Google (layanan Google Play melalui microG) dan instal aplikasi dengan Aurora Store.
- Instal aplikasi kamu sendiri: seret atau pilih `.apk`, atau app bundle (`.apks`, `.xapk`, `.apkm`). Game dalam berkas `.xapk` mendapat data gamenya.
- Pindahkan berkas keluar-masuk HP. Tambah berkas menaruh berkas dari komputermu ke folder Download HP. Ambil berkas menyimpan berkas HP ke komputermu: satu berkas, atau berkas-berkas satu folder sebagai satu `.zip`. Di jendela lebar, portal di samping HP menerima berkas yang dijatuhkan.
- Buka terminal root ke HP: Terminal, di samping HP. Di HP atau jendela sempit, terminalnya berupa konsol satu baris.

### Internet

- Jelajahi internet di HP.
- Jalankan relay pribadi: internet HP kemudian lewat komputermu sendiri, tanpa batas kecepatan. Satu perintah mengambil program kecil ([relay/](relay/README.md)), memeriksa SHA-256-nya, dan menjalankannya di 127.0.0.1. Tanpa Python, tanpa perlu instal apa pun. Panduan relay di halaman berisi perintahnya dan tombol Pakai relay saya, yang me-restart Android dengan relay itu.

### Debug dan adb

- Debug di samping HP: crash aplikasi kamu saat terjadi, log live satu aplikasi, dan layar HP, bahasa, zona waktu, lokasi dan kecepatan jaringan (4G, 3G, lambat atau offline). Daftar zona waktu berisi semua zona, dan daftar lokasi berisi satu kota di tiap zona, keduanya dengan kolom pencarian; lokasi juga bisa diketik sebagai koordinat.
- Unduh status menyimpan pengaturan HP, crash aplikasi kamu, dan log terbarunya sebagai satu berkas teks; halaman tidak menambahkan ID, kunci, atau alamat internet ke dalamnya.
- Pakai adb dan Android Studio di HP melalui relay kamu sendiri: nyalakan Izinkan adb di Debug, jalankan relay, lalu `adb connect 127.0.0.1:15555` di komputer itu ([relay/](relay/README.md) berisi detailnya).

### HP tersimpan, beberapa HP, dan HP bersama

- Simpan HP saya di browser ini dan lanjutkan nanti, atau unduh HP sebagai satu berkas dan muat di komputer lain.
- Jalankan beberapa HP: satu per tab, juga dari versi Android yang sama. Setiap HP punya nama, tersimpan sendiri, dan tampil di HP tersimpan, tempat kamu membuka, mengganti nama, mengunduh, atau menghapusnya. HP-HP dalam satu browser berbagi jaringan lokal (10.0.2.15, 10.0.2.16, ...), untuk game LAN dan pencarian di sekitar.
- Setiap HP baru mendapat ID-nya sendiri: ID Android-nya dan ID yang dibuat aplikasinya tidak sama untuk setiap pengunjung.
- Bagikan HP kamu dengan seseorang saat menelepon (Beta). Tekan Bagikan dan kirim tautannya. Kalian berdua melihat dua kata periksa: bacakan satu sama lain, lalu tekan Kirim. HP berpindah dari browser kamu langsung ke browser mereka, dan mereka melanjutkan dengan salinannya sendiri, login ikut serta. Mereka tidak perlu mengunduh HP dulu.

### Dan juga

- Baca Yang baru (setiap rilis sebagai kartu), Laporkan masalah, Hapus unduhan, Restart Android.
- Rilis lama tetap di alamatnya sendiri: https://vimedroid.dev/v10/, /v9/ dan /v7/.

## Cara kerja

unkernel menjalankan kernel Linux asli sebagai WebAssembly. Untuk Android ada varian kernel dengan binder, BPF, dan layar sentuh. Kode arm64 LineageOS berjalan di emulator arm64 unkernel, yang JIT-nya menerjemahkannya ke WebAssembly, di 4 atau 8 CPU yang berbagi satu memori.

Android menggambar dengan OpenGL ES melalui driver virgl Mesa. virglrenderer, yang dikompilasi ke WebAssembly, memutar ulang gambar di WebGL2.

Halaman memulihkan snapshot HP yang sudah booting (boot dingin memakan waktu sekitar satu menit). Sebelum kamu menekan Start, halaman mengunduh snapshot ditambah bagian image sistem (sekitar 750 sampai 850 MB, tergantung versi) yang dibaca HP yang dipulihkan di awal (sekitar 400 MB semuanya); sisanya mengalir setelah Start. Semuanya disimpan di browser (OPFS) dan diperiksa dengan SHA-256, jadi kunjungan berikutnya tidak mengunduh apa pun.

HP punya internet: kartu jaringannya berbicara Wisp (TCP dan UDP lewat satu WebSocket) ke relay, yang dipilih di bawah Internet dalam pengaturan. Relay VimeDroid adalah server Wisp di Finlandia. Relay itu hanya menerima pengunjung yang lolos captcha, meneruskan TCP ke port web hingga 3 MB/s per pengunjung, meneruskan koneksi terenkripsi, dan tidak menyimpan catatan tentang koneksi itu. Relay pribadi adalah server Wisp milik pengunjung sendiri: `relay/` di komputer mereka (127.0.0.1, port 6001, hanya untuk halaman VimeDroid), atau di server mereka di belakang HTTPS. Lalu lintas HP kemudian keluar lewat koneksi itu, UDP juga.

Tambah berkas, Ambil berkas, dan terminal menjangkau Android melalui tty server di dalam HP. Berkas masuk sebagai pengguna shell Android melalui tampilan penyimpanan Android sendiri, seperti unduhan aplikasi, dan indeks media Android diberi tahu, sehingga aplikasi Files menampilkannya.

Bagikan menyimpan HP, lalu mengirimnya lewat kanal data WebRTC, terenkripsi, langsung dari satu browser ke browser lain. Ruangan di Worker hanya membawa pesan pengaturan dan progres kedua halaman. Rahasia tautan ada setelah `#`, yang tidak dibawa permintaan apa pun, dan kedua halaman menurunkan ruangan dan kata periksa dari rahasia itu.

## Batasan

- Chrome, Edge, Firefox atau Opera di komputer, atau Chrome di HP Android. Brave bisa setelah Shields dimatikan untuk situs ini (halaman memberi tahu pengguna Brave apa yang harus diubah). Halaman memeriksa fitur yang dibutuhkan (JSPI, WebGL2), bukan nama browser.
- HP memakai memori 2048 MB, dengan 4 atau 8 CPU. Memori browser sendiri ditambahkan di atasnya.
- Belum ada iPhone atau iPad.
- Grafis: butuh WebGL2; NVIDIA dan AMD di Windows dan Mali di HP bisa.
- Internet di HP, melalui relay VimeDroid: TCP ke port web saja (tanpa UDP), hingga 3 MB/s per pengunjung. Melalui relay pribadi: tanpa batas kecepatan, UDP juga.
- Skrip relay pribadi berjalan di komputer saja. Di HP, pakai server Wisp kamu sendiri di belakang HTTPS.
- Relay pribadi di Windows (`relay.ps1` dan program-program Windows) sudah dibangun tapi belum dicoba di PC Windows.
- Bagikan butuh kedua browser terhubung langsung. Beberapa jaringan memblokir itu, seperti jaringan HP, kantor, dan hotel: unduh salinan dan kirim berkasnya saja.
- Berkas: Tambah berkas menerima berkas, bukan folder. Satu simpanan dari Ambil berkas maksimal 1 GB.
- Hanya aplikasi arm64.
- Beberapa HP: maksimal 8 dalam satu browser. Jaringan lokal di antara HP tetap di dalam browser itu: tidak ada browser atau komputer lain yang menjangkaunya, dan tidak ada IPv6.
- adb hanya bisa dari komputer yang menjalankan relay, dan saat tab HP terbuka.
- HP yang disimpan di v10 berlanjut di /v10/; halaman menawarkannya.

## Jalankan secara lokal

VimeDroid juga berjalan di komputermu sendiri, dari berkas-berkas rilis GitHub.

Kamu butuh Node.js 22 atau lebih baru, sekitar 1,4 GB ruang disk kosong (2,2 GB dengan semua HP), dan Chrome, Edge, Firefox atau Opera.

```
git clone https://github.com/vimehub/vimedroid
cd vimedroid
node local/run.mjs
```

Lalu buka http://127.0.0.1:8497. Ctrl+C menghentikannya.

- Jalankan lokal hanya menyajikan Android 17.
- Saat pertama dijalankan, halaman, image Android, dan HP untuk 1080 dengan 4 CPU (sekitar 1,3 GB) diunduh ke `local-data/`, dan setiap berkas diperiksa SHA-256-nya. Jalankan berikutnya tidak mengunduh apa pun.
- HP lain (1440, 8 CPU) diunduh saat kamu memilihnya di halaman. `node local/run.mjs --all` mengunduh semuanya sekaligus.
- Hanya komputer yang menjalankannya bisa membuka halaman: halaman butuh koneksi aman, dan tanpa HTTPS browser hanya memberikannya ke 127.0.0.1. Di HP, pakai https://vimedroid.dev.
- Internet HP lewat koneksimu sendiri, tanpa batas kecepatan: server lokal adalah relay-nya (`ws://127.0.0.1:8497/wisp/`), jadi tidak ada relay pribadi yang perlu dijalankan. Relay itu membawa TCP (tanpa UDP) ke alamat publik saja, tidak pernah ke jaringanmu sendiri.
- Halaman tidak punya pemeriksaan manusia dan tidak ada Bagikan.

Untuk membangun halaman, image, atau HP sendiri, lihat [Build dan deploy](#build-dan-deploy-garis-besar).

## Tata letak repo

```
unkernel/   git submodule: port Android dari unkernel (branch wasmdroid/v3)
worker/     Cloudflare Worker yang menyajikan bucket pribadi (worker.mjs, tesnya, file-bucket.mjs, wrangler.jsonc)
            dan ruangan Bagikan (share-room.mjs, Durable Object)
site/       build-site.sh membangun halaman dari ./unkernel sebagai satu rilis; assemble-site.mjs menaruhnya di site/dist
            (diabaikan git) di samping rilis-rilis yang dipertahankan; check-remap.mjs (peta chunk image) dan site-keep.test.mjs
relay/      relay pribadi: relay.sh dan relay.ps1 (disajikan di /relay.sh dan /relay.ps1), program Go yang mereka ambil dari
            /relay/ (vimedroid-relay, server Wisp di 127.0.0.1), build.sh dan tesnya; lihat relay/README.md
local/      local.sh dan serve-local.mjs: pengganti lokal untuk Worker, bucket, dan Turnstile; run.mjs (Jalankan secara
            lokal), wisp.mjs (relay-nya) dan make-release.mjs (berkas-berkas rilisnya, terdaftar di release.json)
deploy/     r2-put.mjs (unggah ke R2), wr.sh (wrangler dengan token), secrets.sh, upload.sh, smoke.sh
```

## Build dan deploy (garis besar)

Clone dengan `git clone --recurse-submodules`. Situs butuh input yang dibangun dengan perkakas `guest/` dan `kernel/` dari fork (lihat `unkernel/guest/README.md`, "The android image"): bundle kernel Android, folder image (`android.erofs` dan `android.id`), kernel default, folder distros, dan build GL. Skrip membacanya dari variabel lingkungan:

| Variabel | Keterangan | Default |
| --- | --- | --- |
| `WASMDROID_ANDROID_KERNEL` | bundle kernel Android yang sudah dibangun (`android-wasmdroid.wasm`) | wajib |
| `WASMDROID_ANDROID_KERNEL_SHA256` | sha256 yang harus dimiliki bundle itu | baris dalam `site/android-kernel.sha256` |
| `WASMDROID_IMAGE_DIR` | folder berisi `android.erofs` dan `android.id` | wajib (server lokal: `./image`) |
| `KW_KERNEL` | bundle kernel default (`default.wasm`) | wajib |
| `KW_DISTROS` | folder distros | wajib |
| `KW_GL` | folder build GL | wajib |
| `WASMDROID_UNKERNEL` | tree unkernel | `./unkernel` |
| `TURNSTILE_KEY` | kunci situs Turnstile publik untuk build deploy | kunci tes Cloudflare |
| `KW_WISP` | server Wisp halaman, rute `/wisp/` situs sendiri (mis. `wss://vimedroid.dev/wisp/`) | tidak ada: tanpa internet |
| `RELAY_BIN_DIR` | program relay dan `SHA256SUMS`-nya (`relay/build.sh OUT`); skrip harus menyematkan jumlah itu | wajib |
| `DISTRO_URL` | path image di situs (deploy menamainya dengan id image) | `/files/distros/android.erofs` |
| `SITE_DIR` | tempat situs dirakit | `site/dist` |
| `BUILD_LOG` | log build | `logs/build-site.log` |
| `PREV_SITE` | folder deploy sebelumnya, yang rilis-rilisnya tetap di situs (lihat Rilis di bawah) | tidak ada: hanya rilis ini |
| `RELEASE_DATE` | hari rilis di `releases.json` (`YYYY-MM-DD`) | hari ini (UTC); build ulang rilis yang dipertahankan mempertahankan harinya |
| `REMAP_JSON` | peta chunk image yang disajikan, yang harus dibawa halaman yang dibangun | `$WASMDROID_IMAGE_DIR/android.erofs.remap.json` bila ada |
| `SET_DIR` | set snapshot: `<resolusi>/<tampilan>/home.kwsnap.gz` dan `data.kwsparse.gz` | `./set` |
| `SET_PREFIX` | path set di bucket dan di situs (`upload.sh`, `smoke.sh`); halaman membaca set-nya di bawah `lineage/v6`, jadi atur `SET_PREFIX=lineage/v6` | `lineage/v5` |
| `IMAGE_FILE` | server lokal: berkas image | `$WASMDROID_IMAGE_DIR/android.erofs` |
| `PORT` | port server lokal | `8497` |
| `STOP`, `DELAY_MS`, `COOKIE_MAX_AGE`, `READ_LOG` | kenop tes server lokal (jawaban berhenti harian, jeda, umur cookie, baca berkas log) | mati |
| `WRANGLER_BIN` | executable wrangler | `wrangler` di PATH |

1. `relay/build.sh OUT` membangun program relay lokal (Go 1.26.4) ke folder di luar repo: `RELAY_BIN_DIR`.
2. `site/build-site.sh` membangun halaman dan merakit `site/dist` (lihat Rilis di bawah), dengan skrip relay di `/relay.sh` dan `/relay.ps1` dan programnya di bawah `/relay/`.
3. `local/local.sh up` menyajikannya secara lokal di 127.0.0.1 (dengan `SET_DIR` dan `WASMDROID_IMAGE_DIR` diatur).
4. `deploy/upload.sh` mengunggah image dan set snapshot ke R2.
5. `deploy/secrets.sh worker/wrangler.jsonc` mengatur secret Worker (`WISP_KEY` juga bila `WISP_KEY_FILE` menyebut berkas kunci server Wisp), lalu `deploy/wr.sh deploy`.
6. `deploy/smoke.sh <URL dasar> <path image>` memeriksa situs yang sudah di-deploy dari luar.

Rilis: setiap rilis halaman adalah folder situs. Id-nya adalah `RELEASE` di `unkernel/web/src/releases.ts`; `site/build-site.sh` membangun halaman untuk `/<id>/` dan menaruhnya, apa yang dimuatnya, dan kernel di `site/dist/<id>/`. `/` adalah salinan halaman rilis terbaru, dan `/releases.json` mencantumkan rilis-rilis yang dipertahankan, yang terbaru terakhir, dengan build yang dijalankan masing-masing. HP tersimpan hanya berlanjut di halaman dari build-nya sendiri, jadi deploy mempertahankan rilis-rilis sebelumnya: `PREV_SITE` adalah folder deploy sebelumnya (terpisah dari `SITE_DIR`: keduanya tidak boleh saling memuat), dan setiap rilis yang dicantumkan `releases.json`-nya disalin dari folder itu. Build ulang rilis yang tercantum (perbaikan hanya-halaman) harus punya build dan memori yang sama; build itu mempertahankan berkas-berkas lamanya, yang masih dimuat tab yang dibuka sebelum deploy, dan harinya, kecuali `RELEASE_DATE` memberi hari lain. Tanpa `PREV_SITE` situs hanya memuat rilis ini. Dengan `REMAP_JSON` build gagal kecuali halaman membawa peta chunk itu. Setelah perakitan, skrip memeriksa bahwa `releases.json` menyebut build ini dan bahwa `/` memuat berkas-berkas rilis terbaru. `node --test site/site-keep.test.mjs` menguji perakitan dan pemeriksaan peta chunk.

Untuk rilis Jalankan secara lokal, bangun halaman dengan `KW_WASMDROID_LOCAL=1` (teks halaman untuk jalankan lokal), manifes HP di `unkernel/web/public/lineage/v6/`, `KW_WISP=ws://127.0.0.1:8497/wisp/` dan `DISTRO_URL` yang menamai image dengan 16 digit hex pertama dari SHA-256-nya (`/files/distros/android-<16 digit hex>.erofs`). Lalu `node local/make-release.mjs --tag TAG --site SITE --image FILE --sets SETS --out OUT` menaruh berkas-berkas rilis dan `SHA256SUMS`-nya di `OUT` (halaman tanpa berkas relay pribadi) dan menulis `local/release.json`. `node --test local/*.test.mjs` menguji relay jalankan lokal (`local/wisp.mjs`).

Skrip deploy membaca token Cloudflare, id akun, kunci R2, dan secret Turnstile dari `~/.config/wasmdroid/cloudflare.env` dan tidak pernah mencetaknya. Set snapshot dibuat dengan perkakas tes yang belum ada di repo ini.

Internet: rute `/wisp/` Worker menerima WebSocket halaman hanya dengan cookie sesi dan Origin situs sendiri, lalu meneruskannya ke server Wisp (`https://wisp.vimedroid.dev/wisp/` di `worker/worker.mjs`) dengan header `X-Wisp-Key` dan alamat pengunjung di `X-Real-IP` (IPv6 per /64). Server Wisp sendiri tidak ada di repo ini: wisp-server-python di belakang Caddy, yang memeriksa kunci; batas per pengunjung, tanpa UDP, dan firewall yang hanya membiarkannya menjangkau alamat publik di port web.

Relay pribadi: `relay/` adalah server Wisp kecil untuk komputer sendiri, jadi internet HP lewat koneksi komputer itu (TCP dan UDP, tanpa batas per pengunjung). `curl -fsSL https://vimedroid.dev/relay.sh | sh` (atau `irm https://vimedroid.dev/relay.ps1 | iex` di Windows) mengambil program untuk komputer itu, memeriksa SHA-256-nya, dan menjalankannya di 127.0.0.1; program itu hanya menerima halaman VimeDroid dan menolak komputer itu beserta jaringan lokalnya. Tidak ada yang perlu diinstal dulu: tanpa Python.

## Lisensi

MIT untuk repo ini (lihat `LICENSE`). Program-program relay juga membawa pustaka standar Go (BSD-3-Clause) dan [github.com/coder/websocket](https://github.com/coder/websocket) (ISC): `relay/LICENSES.md`. Submodule `unkernel` mempertahankan lisensinya sendiri: GPL-2.0-or-later kecuali bila ada berkas yang menyebut lain, GPL-2.0-only untuk patch kernel Linux, dan MIT untuk JavaScript SDK dan halaman (`js/`, `web/`).
Image Android yang disajikan situs, satu per versi Android, memuat LineageOS dan enam aplikasi F-Droid (Kalkulator, Notes dan File Manager dari Fossify, Etar, Fennec F-Droid dan Aurora Store) serta microG, masing-masing di bawah lisensinya sendiri. [Legal](https://vimedroid.dev/legal) mencantumkan sumber tiap versi.
