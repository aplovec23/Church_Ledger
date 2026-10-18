# Church Weekly Ledger

A phone-friendly web app for recording a church's weekly **tithes, offerings, seed/sowing and expenses**, and producing a downloadable weekly report.

## What it does

- **Home** – automatically opens the report for the current week. Each report is named after its Sunday (the week runs Monday–Sunday) and is **due the following Monday**. Reports are marked Open, Due today, Overdue or Submitted.
- **Cash In** – a **Midweek Service** block (Wednesday totals for Tithes, Offering, Sowing) and a spreadsheet-style **Sunday Service** sheet with one row per giver: Tithes, Offering, Sowing, Ministry Support, Others (with a "Specify" column) and a row total. Unnamed giving goes on the **No Name** line.
- **Cash Out (Disbursements)** – Date, Voucher/OR No., Particulars, Account, Received By and Amount.
- **Summary** – a *Statement of Account* in the same order as the church's "Statements of Accounts per Service" workbook: Previous Statement Cash On Hand, Cash In (midweek and Sunday), Cash Out lines, Total Cash In − Total Cash Out, Cash On Hand, and a cash count by denomination with Over/(Short). It also has review checks and signature lines (Prepared by, Counted/Verified by, Noted/Approved by).
- **Download Excel** – one week's statement tab in the same layout as the church workbook (live `SUM` formulas), or **Download all** for a workbook with a Summary tab plus one tab per week.
- **Import your Excel statements** – upload the "Statements of Accounts per Service" workbook (Settings, or Givers → Import). Each tab becomes a weekly report (Wednesday-only tabs join that week's Sunday), names become the givers list with spellings of the same person grouped together, and Cash On Hand is checked against the workbook.
- **Givers list** – a database of names with fuzzy suggestions while typing (handles typos, initials, word order and titles like Bro./Sis./Ptr.). You can edit names, add other spellings, view each person's giving history, find **possible duplicates** and **merge** two or more names into one person. Import from pasted text, CSV or Excel. Export to CSV.
- **Beginning balance** carries forward from the previous report automatically (can be entered manually for the first week).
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
