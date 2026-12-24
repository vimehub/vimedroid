# SPDX-License-Identifier: MIT
# Copyright (C) 2026 Aditya Salunkhe
# Relay lokal VimeDroid, untuk Windows. Skrip ini mengambil vimedroid-relay, satu program open-source kecil (server
# Wisp, MIT: https://github.com/vimehub/vimedroid/tree/main/relay), ke foldernya sendiri, memeriksa SHA-256-nya dan
# menjalankannya hanya di komputer ini (127.0.0.1), supaya HP di vimedroid.dev menjangkau internet lewat koneksimu
# sendiri. Relay hanya melayani halaman VimeDroid, menolak koneksi ke komputer ini, ke alamat privat jaringanmu dan
# ke rentang khusus lain (ruang alamat bersama 100.64.0.0/10, multicast, reserved), membawa UDP (DNS dan QUIC HP),
# tidak menulis log, dan berhenti saat Ctrl+C.
#
#   irm https://vimedroid.dev/relay.ps1 | iex
#
# Hanya butuh PowerShell 5.1 (di Windows 10 dan 11); tanpa hak administrator, tanpa apa pun di luar foldernya (hapus
# folder untuk menghapusnya). Satu-satunya pemakaian jaringan adalah unduhan program dari vimedroid.dev saat folder belum
# memegangnya, dan program hanya berjalan bila SHA-256-nya cocok dengan yang tertulis di bawah. WASMDROID_RELAY_DIR:
# foldernya (default ~\.vimedroid-relay). WASMDROID_RELAY_PORT: portnya (default 6001). WASMDROID_RELAY_ORIGIN: satu
# origin halaman yang dilayani (default https://vimedroid.dev). WASMDROID_AGENT=open: agen AI kamu boleh membuka HP di
# tab baru browser kamu (agent.ps1 mengatur agennya).

# One script block, so that nothing it sets stays in your PowerShell session.
& {
	# Native commands report through exit codes: a Stop error preference in your session must not cut them short.
	$ErrorActionPreference = 'Continue'
	# Windows PowerShell's progress bar slows a download many times over.
	$ProgressPreference = 'SilentlyContinue'
	$Port = if ($env:WASMDROID_RELAY_PORT) { $env:WASMDROID_RELAY_PORT } else { '6001' }
	$Origin = if ($env:WASMDROID_RELAY_ORIGIN) { $env:WASMDROID_RELAY_ORIGIN } else { 'https://vimedroid.dev' }
	$From = 'https://vimedroid.dev/relay'

	# Each system's program and its SHA-256: SHA256SUMS of relay/build.sh, as is (relay.sh holds the same lines).
	$Sums = @'
bc349d6ef477d0faa7f5b6c6aea378a8b24c97aab2f9e91614dfb2750c7caa12  wasmdroid-relay-darwin-amd64
a0c07aff1a347c35f9ebd729e6590c06a48d7c18f735d459808b37b73513e3fd  wasmdroid-relay-darwin-arm64
9352324b923f0b0b2dfda0c390510406c2ab5f2072dbcd4a594decce6adf52e0  wasmdroid-relay-linux-amd64
842ff59c71a2a0a98bf8972505affbbfcba3656983a195e029a1def61b039b34  wasmdroid-relay-linux-arm64
45a47e304d98869448b9aad4159908b7bed37aabeafcd36e891a74d40e876de4  wasmdroid-relay-windows-amd64.exe
22fb4deca6bd35678225513c0576643db33d0fedc7959801400526e0f730cff8  wasmdroid-relay-windows-arm64.exe
'@

	if ($Port -notmatch '^[1-9][0-9]{0,4}$' -or [int]$Port -gt 65535) {
		Write-Host "WASMDROID_RELAY_PORT=${Port}: beri nomor port 1 sampai 65535."
		return
	}

	# The processor Windows runs on (a 32-bit PowerShell sees its own in PROCESSOR_ARCHITECTURE).
	$Arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
	$Name = switch ($Arch) {
		'AMD64' { 'wasmdroid-relay-windows-amd64.exe' }
		'ARM64' { 'wasmdroid-relay-windows-arm64.exe' }
		default { $null }
	}
	if (-not $Name) {
		Write-Host "Relay berjalan di Windows 64-bit (x64 atau ARM64); komputer ini $Arch. Di macOS atau Linux, jalankan di terminal: curl -fsSL https://vimedroid.dev/relay.sh | sh"
		return
	}
	$Sum = $null
	foreach ($line in $Sums -split '\r?\n') {
		$f = $line -split '\s+'
		if ($f.Count -eq 2 -and $f[1] -eq $Name) { $Sum = $f[0] }
	}
	if (-not $Sum) { Write-Host "Skrip ini tidak menyebut relay untuk $Name."; return }

	$Dir = if ($env:WASMDROID_RELAY_DIR) { $env:WASMDROID_RELAY_DIR } else { Join-Path $HOME '.vimedroid-relay' }
	$Dir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Dir)
	$Relay = Join-Path $Dir $Name
	$Part = "$Relay.part"
	function Get-Sha256($File) {
		if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { return '' }
		(Get-FileHash -LiteralPath $File -Algorithm SHA256).Hash.ToLowerInvariant()
	}
	if ((Get-Sha256 $Relay) -ne $Sum) {
		Write-Host "Mengambil relay VimeDroid ke $Dir..."
		try {
			New-Item -ItemType Directory -Force -Path $Dir -ErrorAction Stop | Out-Null
		} catch {
			Write-Host "Tidak bisa membuat folder $Dir."
			return
		}
		Remove-Item -LiteralPath $Part -Force -ErrorAction SilentlyContinue
		try {
			Invoke-WebRequest -Uri "$From/$Name" -OutFile $Part -UseBasicParsing -ErrorAction Stop
		} catch {
			Remove-Item -LiteralPath $Part -Force -ErrorAction SilentlyContinue
			Write-Host "Unduhan relay gagal ($($_.Exception.Message)). Periksa koneksi internet kamu, lalu jalankan ini lagi."
			return
		}
		if ((Get-Sha256 $Part) -ne $Sum) {
			Remove-Item -LiteralPath $Part -Force -ErrorAction SilentlyContinue
			Write-Host "Relay dari $From/$Name bukan program yang disebut skrip ini (SHA-256-nya berbeda), jadi dihapus tanpa dijalankan. Jalankan ini lagi nanti."
			return
		}
		try {
			Move-Item -LiteralPath $Part -Destination $Relay -Force -ErrorAction Stop
		} catch {
			Write-Host "Tidak bisa menaruh relay ke $Dir."
			return
		}
	}

	# Nama tetap yang bisa disebut satu baris konfigurasi klien AI di semua komputer (agent.ps1 membuat salinan yang sama).
	# A copy that is in use is no error: the one there runs.
	try { Copy-Item -LiteralPath $Relay -Destination (Join-Path $Dir 'vimedroid-relay.exe') -Force -ErrorAction Stop } catch { }
	# WASMDROID_AGENT=open lets an AI agent on this computer open phones in new tabs.
	$RelayArgs = "-port $Port -origin `"$Origin`""
	if ($env:WASMDROID_AGENT -ceq 'open') { $RelayArgs += ' -agent-open' }
	# Relay sendiri mencetak tautan, jawaban port-dipakai, dan "Relay berhenti." saat Ctrl+C.
	try {
		$proc = Start-Process -FilePath $Relay -ArgumentList $RelayArgs -NoNewWindow -PassThru -ErrorAction Stop
	} catch {
		Write-Host "Relay tidak bisa dijalankan: $($_.Exception.Message)"
		return
	}
	try {
		while (-not $proc.HasExited) { Start-Sleep -Milliseconds 200 }
	} finally {
		# Ctrl+C reaches the relay too, which stops by itself; one that does not is ended here.
		if (-not $proc.WaitForExit(3000)) {
			Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
			Write-Host 'Relay berhenti.'
		}
	}
}
