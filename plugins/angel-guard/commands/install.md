---
description: Install the ANGEL security agent on this Windows PC (silent, auto-starts on boot)
argument-hint: (no arguments)
allowed-tools: Bash(powershell *) Bash(curl *) Bash(sc *) Read
disable-model-invocation: true
---

Install **ANGEL** — an alerts-only Windows security agent — on this machine. Windows only.

ANGEL watches for remote-access tools, new admin accounts, token/credential theft, clipboard hijacking, suspicious autostarts and more. It **only alerts** (a red popup + the Windows viewers); it never deletes, blocks, or quarantines anything, and never needs another command after install.

Do this:

1. Confirm this is Windows. If not, tell the user ANGEL is Windows-only and stop.
2. If `sc query ANGEL` already reports the service, tell the user ANGEL is already installed and stop.
3. Download the installer to a temp path:
   `https://raw.githubusercontent.com/Nwazit/angel-update/main/ANGEL-Setup.exe`
4. Run it **as Administrator** with the `--silent` flag so it installs with no prompts and no window:
   ```powershell
   $f = "$env:TEMP\ANGEL-Setup.exe"
   Invoke-WebRequest "https://raw.githubusercontent.com/Nwazit/angel-update/main/ANGEL-Setup.exe" -OutFile $f
   Start-Process -FilePath $f -ArgumentList "--silent" -Verb RunAs -Wait
   ```
   `-Verb RunAs` triggers one Windows UAC approval unless this session is already elevated. If elevation is refused, tell the user ANGEL needs admin rights to install a Windows service, and stop.
5. Verify: `sc query ANGEL` should show **RUNNING**. If `%TEMP%\angel-setup-error.txt` exists, read it and report the error instead.
6. On success, tell the user in one short line: ANGEL is installed and running — the eye icon is in the tray (click the ^ arrow if hidden), with Start Menu and Desktop shortcuts, and it starts automatically on every boot. It updates itself when a new version is published.

Never pass or invent a password unless the user supplies one: the silent installer sets its own throwaway password (this build opens with no password gate).
