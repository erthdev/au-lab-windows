# AU·LAB - Laboratory Inventory & Resource Management  (Windows edition)

Arellano University · Web-based inventory, borrowing and equipment-care system for the Science and TLE laboratories.
A real backend (Node.js + Express), a **SQLite** database, role-based access, and every workflow from the SRS (v1.1).

## Contents

1. [What you need](#1-what-you-need)
2. [Install Node.js](#2-install-nodejs)
3. [Get the project (where to put it matters!)](#3-get-the-project)
4. [Install and start - the easy way (double-click)](#4-install-and-start(the-easy-way))
5. [Install and start - with PowerShell](#5-install-and-start(with-powershell))
6. [Sign in and try it](#6-sign-in-and-try-it)
7. [Settings, other computers, and the firewall](#7-settings-other-computers-and-the-firewall)
8. [Run it permanently (starts with Windows)](#8-run-it-permanently)
9. [Troubleshooting](#9-troubleshooting)
10. [Backups, updates and health checks](#10-backups-updates-and-health-checks)
11. [What's inside the project](#11-whats-inside-the-project)

---

## 1. What you need

| Requirement | Detail |
|---|---|
| **Windows** | Windows 10 (version 1809 or newer) or Windows 11; 64-bit Intel/AMD is the expected target. ARM64 PCs may need extra build tools (see Troubleshooting) |
| **Node.js** | **22 LTS** recommended (20.12 or newer works, but `npm test` needs Node 22 or newer on Windows) |
| **Internet** | Needed once, to download libraries during install |
| **Disk / RAM** | About 200 MB; 512 MB RAM is plenty |
| **Database server** | **None.** SQLite is a single file (`data\aulab.sqlite`) |

---

## 2. Install Node.js

**Option A - installer (easiest).** Download **"Node.js 22 LTS"** from <https://nodejs.org> and run it. Accept the default
options. (You do *not* need to tick "Automatically install the necessary tools" unless Troubleshooting tells you to.)

**Option B - winget** (built into Windows 11 and recent Windows 10). In PowerShell:

```powershell
winget install OpenJS.NodeJS.LTS
```

**Then close all terminal windows and open a new one** (so Windows picks up the new PATH) and check:

```powershell
node --version     # should print v22.x.x (minimum v20.12.0)
npm --version
```

---

## 3. Get the project

1. **Extract the whole zip.** In File Explorer: right-click `au-lab-windows.zip` → **Extract All…**. Do not run files from
   inside the zip preview, it will not work.
2. **Extract to a short, simple path such as `C:\au-lab`.** This is important for two reasons:
   - ⚠️ **Do not put it in OneDrive, Dropbox, Google Drive or any synced folder** (that includes `Documents` and `Desktop` on
     many PCs, where OneDrive backs them up automatically). Sync programs lock and re-upload the database file while the
     system is using it, which causes "database is locked" errors and can damage the data. `C:\au-lab` is safe.
   - Short paths avoid Windows' 260-character path limit.
3. You should now have `C:\au-lab\package.json`, `C:\au-lab\server\`, `C:\au-lab\public\`, and the `.bat` files.
   If you see another `au-lab` folder inside, open it - `package.json` must be in the folder you work from.

> If Windows says the files are blocked: right-click the **zip** (before extracting) → **Properties** → tick **Unblock** → OK.

---

## 4. Install and start (the easy way)

The folder contains helper files you can double-click:

| File | What it does |
|---|---|
| **`install.bat`** | Checks Node.js, then downloads the libraries. **Run this once first.** |
| **`start.bat`** | Starts AU·LAB and opens your browser at the right address. **Keep its window open** while people use the system; close it (or press Ctrl+C) to stop |
| `backup.bat` | Makes a verified backup of the database now (saved in `data\backups`) |
| `check-data.bat` | Verifies the data is consistent (stock counts, assets, requests) |
| `run-tests.bat` | Runs the 59 automated tests |

**Steps:** double-click **`install.bat`** → wait for "Done!" → double-click **`start.bat`**.

> **"Windows protected your PC" (SmartScreen)?** Click **More info → Run anyway**. The `.bat` files are plain text - you can
> open them in Notepad to see exactly what they do.

---

## 5. Install and start (with PowerShell)

If you prefer typing (or the `.bat` files are blocked), open PowerShell **in the project folder** (in File Explorer, open
`C:\au-lab`, click the address bar, type `powershell`, press Enter):

```powershell
npm install
npm start
```

Open **http://localhost:3000** in your browser. Stop with **Ctrl+C**.

Other commands (the same on Windows as everywhere):

| Command | Purpose |
|---|---|
| `npm start` | Run the app |
| `npm run dev` | Run with auto-restart when files change |
| `npm test` | Run all 59 tests (needs Node 22+) |
| `npm run db:backup` / `npm run db:restore -- <file>` | Backup / restore |
| `npm run db:check` | Verify data consistency |
| `npm run db:reset` | **Delete** the database and reload demo data (development) |

> **"npm.ps1 cannot be loaded because running scripts is disabled"?** Either use **Command Prompt** (`cmd`) instead of
> PowerShell, or run this once and retry:
> ```powershell
> Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
> ```

---

## 6. Sign in and try it

On first start the app creates `data\aulab.sqlite`, loads **demo data**, and shows one-click demo accounts on the sign-in page.
All demo accounts use the password **`Demo@2026`**.

| Username | Role | Laboratories |
|---|---|---|
| `msantos` | Laboratory Coordinator (Dr. Maria Santos) | Science, TLE |
| `ecruz` | Laboratory Coordinator | TLE |
| `rvillanueva` | Laboratory Staff | Science, TLE |
| `areyes`, `clim` | Teacher | Science |
| `pdizon`, `ngarcia` | Teacher | TLE |
| `admin` | System Administrator | all |

**Try the main workflow:** sign in as `areyes` (teacher) → **New request** → sign out → sign in as `msantos` (coordinator)
→ **Approve → Release → Process return**.

---

## 7. Settings, other computers, and the firewall

**Settings file.** Copy `.env.example` to `.env` and edit it with Notepad. This is the same on every system and the easiest
way to change the port or any other setting:

```powershell
copy .env.example .env
notepad .env
```

(Remove the `#` at the start of a line to activate it. Restart the app after changing it.)

**One-off port change** (instead of editing `.env`):

```powershell
$env:PORT=3001; npm start          # PowerShell
```
```bat
set PORT=3001 && npm start         # Command Prompt
```

**Letting other computers connect.** The app listens on all network interfaces on port 3000. The first time you start it,
Windows Defender Firewall asks whether to allow Node.js: choose **Private networks** if others on your school network
need access, or **Cancel** if only you will use it. To add the rule yourself (PowerShell **as Administrator**):

```powershell
New-NetFirewallRule -DisplayName "AU-LAB" -Direction Inbound -Protocol TCP -LocalPort 3000 -Action Allow -Profile Private
```

Find this computer's address with `ipconfig` (look for *IPv4 Address*), then others browse to `http://<that-address>:3000`.

> ⚠️ **In the default (development) mode the sign-in page lists the demo accounts and their password.** Do not expose that on a
> shared or public network. For real use switch to **production mode** ([section 8](#8-run-it-permanently)).

---

## 8. Run it permanently

`start.bat` only runs while its window is open. To start AU·LAB automatically when Windows starts, first **switch to production
mode** by putting these lines in `C:\au-lab\.env` (create it as in section 7):

```ini
NODE_ENV=production
PORT=3000
ADMIN_INITIAL_PASSWORD=choose-a-strong-password-1
# Only if you will NOT use HTTPS (closed, trusted network) - less secure:
# COOKIE_SECURE=0
```

**Production mode means:** no demo data and no demo accounts. The first administrator is `admin` with the password above
(if left empty, a random one is written once to `logs\app.log`). Sign in, then change it in **Settings**. Production mode also
expects **HTTPS** - the session cookie is marked `Secure`, so sign-in only works over HTTPS unless you set `COOKIE_SECURE=0`.

> If you already ran development mode, the demo data is already in `data\aulab.sqlite`. For a clean production start, stop the
> app, delete the `data` folder's `aulab.sqlite*` files (back them up first if needed), and start again.

### Option A - Windows Task Scheduler (built in)

Open **Command Prompt as Administrator** and run (adjust `C:\au-lab` and the Node path if yours differ - check with `where node`):

```bat
schtasks /Create /TN "AU-LAB" /SC ONSTART /RU SYSTEM /RL HIGHEST /F ^
  /TR "cmd /c cd /d C:\au-lab && \"C:\Program Files\nodejs\node.exe\" server\index.js >> logs\service.log 2>&1"
schtasks /Run /TN "AU-LAB"
```

Stop / remove it: `schtasks /End /TN "AU-LAB"` and `schtasks /Delete /TN "AU-LAB" /F`.
Check it is up: open <http://localhost:3000/api/system/health> - you should see `{"status":"ok",…}`.

### Option B - NSSM (a small third-party tool that turns any program into a Windows service)

Install NSSM (`winget install NSSM.NSSM` or from <https://nssm.cc>), then in an Administrator Command Prompt:

```bat
nssm install AU-LAB "C:\Program Files\nodejs\node.exe" server\index.js
nssm set AU-LAB AppDirectory C:\au-lab
nssm set AU-LAB Start SERVICE_AUTO_START
nssm start AU-LAB
```

### HTTPS (recommended for production)

Put a reverse proxy in front. **Caddy** is the simplest: `winget install CaddyServer.Caddy`, create a `Caddyfile`:

```
lab.example.edu {
    reverse_proxy localhost:3000
}
```

and add `TRUST_PROXY=1` to `.env`. Open the HTTPS port (443) in the firewall instead of 3000. Full checklist: `docs\OPERATIONS.md`.

---

## 9. Troubleshooting

| Problem | What to do |
|---|---|
| `'node' is not recognized…` | Node.js is not installed, or the terminal was opened before installing. Install it ([section 2](#2-install-nodejs)), then open a **new** terminal |
| `npm.ps1 cannot be loaded… running scripts is disabled` | Use Command Prompt, or `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` |
| `install.bat` says Node is too old | Install the current **Node.js 22 LTS** from <https://nodejs.org> |
| `npm install` fails with `gyp`, `MSBuild`, `Visual Studio` or `Python` errors | The prebuilt database binary could not be downloaded (blocked network, or an ARM64 PC), so npm tried to compile it. Easiest fix: re-run the Node.js installer and tick **"Automatically install the necessary tools"**; or install *Visual Studio Build Tools* with the **Desktop development with C++** workload. Then delete the `node_modules` folder and run `install.bat` again |
| `npm install` fails on a school/company network | The network may block `registry.npmjs.org` or `github.com`. Ask IT to allow them, or configure the proxy: `npm config set proxy http://host:port` and `npm config set https-proxy http://host:port` |
| "Port 3000 is already in use" | Another program uses it. Use another port ([section 7](#7-settings-other-computers-and-the-firewall)), or find the program: `netstat -ano \| findstr :3000` then `taskkill /PID <number> /F` |
| "database is locked" / `SQLITE_BUSY`, or odd data errors | Most often the project is in a **OneDrive/Dropbox/synced folder** - move it to `C:\au-lab` (stop the app, back up `data\` first). Otherwise another program has the database open (a SQLite viewer, or antivirus scanning it); close it or exclude the `data` folder from antivirus scanning |
| "path too long" while extracting | Extract to a short path such as `C:\au-lab` |
| Browser says "can't reach this page" | The server is not running (is the `start.bat` window open?), or you used the wrong address/port |
| Other computers cannot connect | Allow the port in Windows Defender Firewall ([section 7](#7-settings-other-computers-and-the-firewall)); use the server's IPv4 address, not `localhost` |
| In production mode, sign-in does nothing | The cookie is `Secure` and needs HTTPS - use HTTPS via a proxy, or (closed network only) set `COOKIE_SECURE=0` in `.env` |
| Locked out after failed sign-ins | After 5 failures per username it locks for 15 minutes; wait, or restart the app |
| Garbled characters in the console | Harmless. Use Windows Terminal, or run `chcp 65001` first |
| Something else broke | Open `logs\app.log` (one JSON line per event). Errors show a **reference ID** you can search for. See `docs\TROUBLESHOOTING.md` |

---

## 10. Backups, updates and health checks

Your data is **`data\aulab.sqlite`** (plus backups in `data\backups\`). **Back up the whole `data` folder**, and copy backups
to another drive or computer regularly.

- **Backup now:** double-click `backup.bat` (or `npm run db:backup`). Automatic backups also run daily and keep the newest 14.
- **Check the data:** double-click `check-data.bat`.
- **Health:** <http://localhost:3000/api/system/health> shows `{"status":"ok"}`.
- **Restore** (stop the app first - close the `start.bat` window or stop the task/service):
  ```powershell
  npm run db:restore -- aulab-YYYYMMDD-HHMMSS.sqlite
  ```
  Your current database is saved aside first. Then start the app again.
- **Update to a new version:** make a backup → stop the app → replace the project files with the new version, **keeping your
  `data` folder and `.env`** → run `install.bat` (or `npm install`) → start the app. Schema changes apply automatically.

---

## 11. What's inside the project

| Area (SRS) | What you can do |
|---|---|
| Sign-in / sessions (UC-001) | Username or email + password; lockout after repeated failures; server-side sessions; CSRF protection |
| Dashboards (UC-015) | Role-based: laboratory/school overview, readiness per lab, attention list, recent activity; teacher's personal view |
| Inventory (UC-004/005/007) | Create/edit/archive; search, filter, sort, paginate on the server; stock-in / stock-out / adjustment / transfer with a full ledger |
| Equipment & assets (UC-006) | Every unit has a unique Asset ID (`MIC-003`), status, condition, history and "who has it now" |
| Borrowing (UC-008–011) | Multi-item requests → approve/reject → release specific assets → partial/complete return, damaged & missing handling, overdue detection |
| Maintenance & damage/loss (UC-012) | Taking equipment offline, completion with new condition, incident records |
| Reports (UC-013) | Inventory, borrowing, equipment, stock movement - on screen, print, CSV |
| Audit trail (UC-014) | Append-only (enforced by the database), filterable, exportable |
| Users, labs, categories (UC-002/003) | Admin-managed; labs and categories are data, not code |
| Backups & health | Verified automatic backups, integrity checker, diagnostics page |

```
server\        Node + Express + SQLite backend (config.js is the only file that reads settings)
  db\            connection, migrations, seed, backup, integrity checker
  modules\<x>\   one folder per feature: routes -> service -> repo (+ schemas)
public\        front end (plain ES modules, no build step)
tests\         59 automated tests (API + browser-level UI)
scripts\       command-line tools, including check-node.js and open-browser.js (used by the .bat files)
docs\          ARCHITECTURE, API, DEVIATIONS, OPERATIONS, TROUBLESHOOTING, TRACEABILITY
development\   your original planning & design documents (untouched)
legacy\        the original static prototype, kept for reference
data\  logs\   the database + backups, and the server log (created at runtime)
*.bat          double-click helpers for Windows
```

More documentation: `docs\ARCHITECTURE.md` (how data flows, how to add features) · `docs\TROUBLESHOOTING.md` ·
`docs\DEVIATIONS.md` (differences from the design documents) · `docs\OPERATIONS.md` · `docs\TRACEABILITY.md` · `docs\API.md`
