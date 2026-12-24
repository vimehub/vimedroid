#!/bin/sh
# SPDX-License-Identifier: MIT
# Copyright (C) 2026 Aditya Salunkhe
# Relay lokal VimeDroid, untuk macOS dan Linux. Skrip ini mengambil vimedroid-relay, satu program open-source kecil
# (server Wisp, MIT: https://github.com/vimehub/vimedroid/tree/main/relay), ke foldernya sendiri, memeriksa
# SHA-256-nya dan menjalankannya hanya di komputer ini (127.0.0.1), supaya HP di vimedroid.dev menjangkau internet
# lewat koneksimu sendiri. Relay hanya melayani halaman VimeDroid, menolak koneksi ke komputer ini, ke alamat
# privat jaringanmu dan ke rentang khusus lain (ruang alamat bersama 100.64.0.0/10, multicast, reserved),
# membawa UDP (DNS dan QUIC HP), tidak menulis log, dan berhenti saat Ctrl+C.
#
#   curl -fsSL https://vimedroid.dev/relay.sh | sh
#
# Hanya butuh curl; tanpa sudo, tanpa apa pun di luar foldernya (hapus folder untuk menghapusnya). Satu-satunya
# pemakaian jaringan adalah unduhan program dari vimedroid.dev saat folder belum memegangnya, dan program hanya
# berjalan bila SHA-256-nya cocok dengan yang tertulis di bawah.
# WASMDROID_RELAY_DIR: foldernya (default ~/.vimedroid-relay). WASMDROID_RELAY_PORT: portnya (default 6001).
# WASMDROID_RELAY_ORIGIN: satu origin halaman yang dilayani (default https://vimedroid.dev). WASMDROID_AGENT=open: agen AI
# kamu boleh membuka HP di tab baru browser kamu (agent.sh mengatur agennya).

PORT=${WASMDROID_RELAY_PORT:-6001}
ORIGIN=${WASMDROID_RELAY_ORIGIN:-https://vimedroid.dev}
FROM=https://vimedroid.dev/relay

# Each system's program and its SHA-256: SHA256SUMS of relay/build.sh, as is (relay.ps1 holds the same lines).
SUMS='
bc349d6ef477d0faa7f5b6c6aea378a8b24c97aab2f9e91614dfb2750c7caa12  wasmdroid-relay-darwin-amd64
a0c07aff1a347c35f9ebd729e6590c06a48d7c18f735d459808b37b73513e3fd  wasmdroid-relay-darwin-arm64
9352324b923f0b0b2dfda0c390510406c2ab5f2072dbcd4a594decce6adf52e0  wasmdroid-relay-linux-amd64
842ff59c71a2a0a98bf8972505affbbfcba3656983a195e029a1def61b039b34  wasmdroid-relay-linux-arm64
45a47e304d98869448b9aad4159908b7bed37aabeafcd36e891a74d40e876de4  wasmdroid-relay-windows-amd64.exe
22fb4deca6bd35678225513c0576643db33d0fedc7959801400526e0f730cff8  wasmdroid-relay-windows-arm64.exe
'

say() { printf '%s\n' "$*"; }
fail() { printf '%s\n' "$*" >&2; exit 1; }

# The SHA-256 SUMS gives a program.
pinned() {
	printf '%s\n' "$SUMS" | while read -r sum name; do
		if [ "$name" = "$1" ]; then
			printf '%s\n' "$sum"
		fi
	done
}

# A file's SHA-256, with the tool each system has; nothing for a missing file.
sha256() {
	[ -f "$1" ] || return 0
	if [ "$os" = Darwin ]; then
		set -- "$(shasum -a 256 <"$1")"
	else
		set -- "$(sha256sum <"$1")"
	fi
	printf '%s\n' "${1%% *}"
}

main() {
	case $PORT in
	'' | 0* | *[!0-9]* | ??????*) fail "WASMDROID_RELAY_PORT=$PORT: give a port number from 1 to 65535." ;;
	esac
	[ "$PORT" -le 65535 ] || fail "WASMDROID_RELAY_PORT=$PORT: give a port number from 1 to 65535."

	os=$(uname -s)
	arch=$(uname -m)
	case $os/$arch in
	Darwin/arm64) name=wasmdroid-relay-darwin-arm64 ;;
	Darwin/x86_64) name=wasmdroid-relay-darwin-amd64 ;;
	Linux/x86_64) name=wasmdroid-relay-linux-amd64 ;;
	Linux/aarch64 | Linux/arm64) name=wasmdroid-relay-linux-arm64 ;;
	*) fail "Relay berjalan di macOS dan di Linux dengan prosesor Intel, AMD atau ARM 64-bit; komputer ini $os $arch. Di Windows, jalankan di PowerShell: irm https://vimedroid.dev/relay.ps1 | iex" ;;
	esac
	tool=sha256sum
	[ "$os" != Darwin ] || tool=shasum
	command -v "$tool" >/dev/null 2>&1 || fail "Pemeriksaan relay butuh $tool, yang tidak ada di komputer ini. Instal dulu (di Linux sudah ada di coreutils atau busybox), lalu jalankan skrip ini lagi."
	command -v curl >/dev/null 2>&1 || fail "Unduhan relay butuh curl. Instal dulu, lalu jalankan skrip ini lagi."

	sum=$(pinned "$name")
	[ -n "$sum" ] || fail "Skrip ini tidak menyebut relay untuk $name."
	dir=${WASMDROID_RELAY_DIR:-$HOME/.vimedroid-relay}
	relay=$dir/$name
	if [ "$(sha256 "$relay")" != "$sum" ]; then
		say "Mengambil relay VimeDroid ke $dir..."
		mkdir -p "$dir" || fail "Tidak bisa membuat folder $dir."
		rm -f "$relay.part"
		if ! curl -fsSL --proto '=https' -o "$relay.part" "$FROM/$name"; then
			rm -f "$relay.part"
			fail "Unduhan relay gagal (lihat di atas). Periksa koneksi internet kamu, lalu jalankan skrip ini lagi."
		fi
		if [ "$(sha256 "$relay.part")" != "$sum" ]; then
			rm -f "$relay.part"
			fail "Relay dari $FROM/$name bukan program yang disebut skrip ini (SHA-256-nya berbeda), jadi dihapus tanpa dijalankan. Jalankan skrip ini lagi nanti."
		fi
		chmod 755 "$relay.part" && mv -f "$relay.part" "$relay" || fail "Tidak bisa menaruh relay ke $dir."
	fi
	# Nama tetap yang bisa disebut satu baris konfigurasi klien AI di semua komputer (agent.sh membuat tautan yang sama).
	ln -sfn "$name" "$dir/vimedroid-relay" 2>/dev/null || true
	# WASMDROID_AGENT=open lets an AI agent on this computer open phones in new tabs.
	open=
	if [ "${WASMDROID_AGENT:-}" = open ]; then
		open=-agent-open
	fi
	# Relay sendiri mencetak tautan, dan "Relay berhenti." saat Ctrl+C.
	exec "$relay" -port "$PORT" -origin "$ORIGIN" ${open:+"$open"} </dev/null
}

main "$@"
