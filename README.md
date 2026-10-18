# Church Weekly Ledger

A phone-friendly web app for recording a church's weekly **tithes, offerings, seed/sowing and expenses**, and producing a downloadable weekly report.

## What it does

- **Home** – automatically opens the report for the current week. Each report is named after its Sunday (the week runs Monday–Sunday) and is **due the following Monday**. Reports are marked Open, Due today, Overdue or Submitted.
- **Cash In (Receipts)** – a spreadsheet-style sheet with one row per giver: Tithes, Offering, Seed/Sowing, Other Receipts (with a "Specify" fund column) and a row total. Unnamed plate collection goes on the **Loose / Plate Offering** line.
- **Cash Out (Disbursements)** – Date, Voucher/OR No., Particulars, Account, Received By and Amount.
- **Summary** – a *Weekly Statement of Receipts and Disbursements*: beginning cash, receipts by type, disbursements by account, ending cash on hand. It also has receipts by giver, a cash count by denomination with Over/(Short), review checks, and signature lines (Prepared by, Counted/Verified by, Noted/Approved by).
- **Download Excel** – one `.xlsx` workbook with Summary, Cash In and Cash Out sheets (totals are live `SUM` formulas).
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
