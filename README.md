# ANGEL — install

ANGEL is an **alerts-only** Windows security agent: it watches for remote-access tools, new admin
accounts, token/credential theft, clipboard hijacking, suspicious autostarts and more, and shows a
red alert with what it found. It **never** deletes, blocks, or quarantines anything.

## Install it with your Claude agent (no command to remember)

Add this repository as a plugin, then install it — your agent does the rest:

1. **Add the marketplace** (one time): `/plugin marketplace add Nwazit/angel-update`
   (In the desktop app you can also open the plugins panel and add the repo there.)
2. **Install the plugin**: `/plugin install angel@angel-guard` — or click *Install* on **angel** in the plugins panel.
3. **Run it**: `/angel:install`

Your agent downloads the installer, runs it with admin rights silently, and confirms ANGEL is running.

## What the install does

- Installs ANGEL as a Windows **service** (runs 24/7, **auto-starts on every boot**) with a watchdog.
- Adds **Start Menu** and **Desktop** shortcuts (the ANGEL eye).
- **Updates itself** when a newer version is published here (in-app "Update" button → downloads,
  verifies, and restarts automatically).

Needs Administrator (one UAC approval) because it registers a Windows service.

## Remove it

Start Menu → **Remove ANGEL**, or Settings → Apps → Installed apps → ANGEL.

---

*Files in this repo: `ANGEL-Setup.exe` (the installer), `latest.json` + `angel-0.3.0.zip` (the
auto-update feed), and the Claude plugin under `plugins/angel-guard/`.*
