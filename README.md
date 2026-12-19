# ANGEL

A silent, always-on Windows security watcher. It watches for the attacks that actually hit
people — remote-desktop takeovers, sneaky new admin accounts, browser **token/session theft**,
clipboard-hijacking of crypto addresses, silent scripts, persistence and wallet-file grabs — and
when it sees one it shows a red full-screen alert and opens the right Windows viewer.

**ANGEL only alerts. It never deletes, quarantines, blocks or changes anything.** You stay in control.

---

## Install — one command

Open **PowerShell** and paste this one line:

```powershell
powershell -ExecutionPolicy Bypass -c "irm https://raw.githubusercontent.com/Nwazit/angel-update/main/install.ps1 | iex"
```

It downloads ANGEL, the **setup window opens**, you approve the Windows prompt, and it installs:

- the **watcher** — an always-on background service (starts on every boot),
- the **auto-update watcher** — keeps ANGEL up to date on its own,
- **Start-menu + Desktop** shortcuts (the ANGEL eye).

When it finishes, the ANGEL eye sits in your taskbar corner. Right-click it → **Settings**.

## Install — inside Claude Code (no command to paste)

1. `/plugin marketplace add Nwazit/angel-update`
2. `/plugin install angel@angel-guard`
3. `/angel:install`

## Updating

ANGEL updates itself. When a new version ships, the app shows an **Update** bar — one click,
and it swaps itself and restarts. Nothing to download by hand.

## Removing

Start menu → **Remove ANGEL**, or Settings → Apps → Installed apps → **ANGEL**.

---

*Files here:* `install.ps1` (one-command bootstrap) · `ANGEL-Setup.exe` (the installer) ·
`angel-*.zip` + `latest.json` (the auto-update feed) · `plugins/angel-guard/` (the Claude plugin).
