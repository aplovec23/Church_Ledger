# Church Weekly Ledger

A phone-friendly web app for recording a church's weekly **tithes, offerings, seed/sowing and expenses**, and producing a downloadable weekly report.

## What it does

- **Home** – automatically opens the report for the current week. Each report is named after its Sunday (the week runs Monday–Sunday) and is **due the following Monday**. Reports are marked Open, Due today, Overdue or Submitted.
- **Cash In** – a **Midweek Service** block (Wednesday totals for Tithes, Offering, Sowing) and a spreadsheet-style **Sunday Service** sheet with one row per giver: Tithes, Offering, Sowing, Ministry Support, Others (with a "Specify" column) and a row total. Unnamed giving goes on the **No Name** line.
- **Cash Out (Disbursements)** – Date, Voucher/OR No., Particulars, Account, Received By and Amount. Utilities rows also have a **Bill month** cell for the month the bill covers.
- **Expenses** – every Cash Out entry for a week, month, quarter, midyear or year, per fund or all funds: totals, change from the period before, grouped by type, description, received by, month or fund, a search box, a Utilities-by-bill-month table, and an Excel download. Admins and Pastors see it by default; the admin can tick **Expenses** for anyone else in Settings → People.
- **Summary** – a *Statement of Account* in the same order as the church's "Statements of Accounts per Service" workbook: Previous Statement Cash On Hand, Cash In (midweek and Sunday), Cash Out lines, Total Cash In − Total Cash Out, Cash On Hand, and a cash count by denomination with Over/(Short). It also has review checks and signature lines (Prepared by, Counted/Verified by, Noted/Approved by).
- **Download Excel** – one week's statement tab in the same layout as the church workbook (live `SUM` formulas), or **Download all** for a workbook with a Summary tab plus one tab per week.
- **Import your Excel statements** – upload the "Statements of Accounts per Service" workbook (Settings, or Givers → Import). Each tab becomes a weekly report (Wednesday-only tabs join that week's Sunday), names become the givers list with spellings of the same person grouped together, and Cash On Hand is checked against the workbook.
- **Givers list** – a database of names with fuzzy suggestions while typing (handles typos, initials, word order and titles like Bro./Sis./Ptr.). You can edit names, add other spellings, view each person's giving history, find **possible duplicates** and **merge** two or more names into one person. Import from pasted text, CSV or Excel. Export to CSV.
- **Beginning balance** carries forward from the previous report automatically (can be entered manually for the first week).
- **Save** (after the entries on Cash In and Cash Out, and on Sign-off) saves at once; entries also save as you type. Save and **Download** check whether the report is finished (it has entries, no review items left, and Counted and Verified names) and mark it **Complete**, or say what is left. A Complete report stays editable and goes back to Open if a later change leaves something to fix.
- **Submit** locks a report; **Reopen** unlocks it.

## Files

| Path | Purpose |
| --- | --- |
| `app/church-ledger.html` | The whole app (HTML, CSS, JS). Source of truth. |
| `web/` | Installable web app: `index.html` (built), manifest, offline service worker, icons. |
| `scripts/build.sh` | Rebuilds `web/index.html` from `app/church-ledger.html`. |

## Run it

```bash
./scripts/build.sh
cd web && python3 -m http.server 8080   # then open http://localhost:8080
```

Host the `web/` folder on any static host (GitHub Pages, Netlify, etc.). On a phone, open the site and choose **Add to Home Screen** to install it as an app; it then works offline.

## Where data is stored

- Hosted as a standalone site: data stays in that browser (use **Settings → Download backup** and **Restore** to move it between devices).
- Opened as a claude.ai artifact: data is saved in the artifact's shared online database, so everyone with access sees the same records.

## Importing your existing givers sheet

In Google Sheets: **File → Download → CSV** (or .xlsx). In the app: **Givers → Import → Upload CSV / Excel**. The column whose title contains "Name" is used; otherwise the first column.

## Google Drive upload

When the app is opened inside Claude and Google Drive is connected (claude.ai Settings → Connectors), **Settings → Google Drive** saves statements as Excel files to a Drive folder: the full-year workbook in the folder you choose, and one file per week in a "Weekly Statements" folder inside it. Each report has a **Save to Drive** button, and submitted reports upload automatically (can be turned off). Re-uploading replaces the earlier file (the old copy goes to Drive's trash).

## Portable copy with data

**Settings → Google Drive → Save app copy + data to Drive** (or **Download app copy with data**) produces one `.html` file containing the whole app and every record. Opening it in a browser that has no ledger data yet loads that data automatically; after that it saves in that browser. A `.json` backup is saved alongside it and can be restored from **Settings → Restore from backup**.

## Firebase hosting (Google sign-in, shared online data)

The app runs on Firebase when `web/firebase-config.js` contains a config:

- **Hosting** serves the `web/` folder at `https://<project>.web.app` (installable on phones).
- **Google sign-in**: only the owner (set in `firestore.rules`) and the emails listed in **Settings → Account & members** can open the ledger.
- **Firestore** stores settings, givers and weekly reports (same layout as before), with offline caching.
- **Google Drive**: signing in also asks for Drive access limited to files this app creates, so the Drive upload buttons work directly.

### One-time setup (Firebase console)

1. https://console.firebase.google.com → **Create a project** (e.g. `church-ledger`). Google Analytics is not needed.
2. **Build → Authentication → Get started → Google → Enable**, choose a support email, **Save**.
3. **Build → Firestore Database → Create database** → location `asia-southeast1 (Singapore)` → **Start in production mode**.
4. **Project settings (gear) → General → Your apps → Web (`</>`)** → register `Church Ledger` → copy the `firebaseConfig` values into `web/firebase-config.js`.
5. **Deploy key**: Google Cloud console → **IAM & Admin → Service Accounts** (same project) → **Create service account** `github-deploy` with role **Firebase Admin** → open it → **Keys → Add key → JSON**. In GitHub: repo **Settings → Secrets and variables → Actions → New repository secret** named `FIREBASE_SERVICE_ACCOUNT`, paste the whole JSON.

After that, every push deploys the site and the database rules (`.github/workflows/firebase-deploy.yml`).

### Moving existing data in

In the old app: **Settings → Download backup (.json)**. In the Firebase app, signed in as the owner: **Settings → Restore from backup**.

### Testing locally

`npx firebase-tools emulators:start --only auth,firestore --project demo-church`, then serve `web/` with a `firebase-config.js` that sets `projectId: "demo-church"` and `emulator: { auth: "http://127.0.0.1:9099", firestore: "127.0.0.1:8080" }`.

## Funds: Cash and Online

Money is kept in two funds, each with its own holder and report:

- **Cash** (reports in `weeks/{sunday}`) and **Online** (GCash/bank, reports in `funds/online/weeks/{sunday}`). Names, holders and default Counted / Verified / Noted names are set in **Settings → Funds**.
- Every report screen has a fund switch. **Summary → All funds** is the combined report: all entries together, each fund's balance with its holder, and **Total funds**.
- Online entries have a **Ref #** column. **Move money** (Cash Out tab) records deposits/withdrawals between funds; they change each fund's balance but are not cash in or out.
- **Who can edit:** the owner edits everything. In **Settings → Account & members** the owner gives each member a fund; members edit only that fund and see the rest read-only. `firestore.rules` enforces this on the server.
- Downloads (Excel / JPEG) ask which fund, or all funds combined. **Givers → Download** gives each giver's totals for any date range, plus a Details sheet.
