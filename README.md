# RentPulse

A zero-install, offline single-file HTML reporting and analytics tool for social housing rent and arrears ledgers. Drop a monthly Pyramid **ZE1 Period Movement** CSV — or open an entire folder of historical exports — to generate an executive report pack, multi-month trend dashboard, and filterable tenant action list in seconds.

## Features

- **Executive Report Pack:** Generates a print-ready A4 landscape report (one section per page) covering headline KPIs, arrears trend, income collection by site, hostel vs. permanent breakdown, arrears bands and Red/Amber/Green ratings, month-on-month movement, top 10 cases, watch list (£1,500+), non-payers, block clusters, suggested actions, and basis of preparation.
- **Multi-Month History Dashboard:** Recursively reads a folder of Period Movement CSVs (ignoring Day Books, edited copies, and non-report files), selects the latest run for each month, and renders interactive KPI sparklines, stacked hostel/permanent area charts, a movement waterfall bridge, collection rate bars, RAG trends, rising/falling balance counts, and a cross-filtering scheme heatmap.
- **Tenant History Drawer:** Click any tenant from the dashboard, report tables, or Tenants tab to inspect their full month-by-month balance trajectory, rent charged vs. paid chart, and ledger breakdown.
- **Actionable Tenants Tab:** Filter by scheme, tenure type (Hostel/Permanent), RAG rating, watch list, movement direction, or zero-payment status. Export filtered selections to CSV or click **Copy for Letter Writer** to paste directly into **Letterpress** batch mode.

## Supported Input Formats

1. **Standard Pyramid ZE1 Period Movement CSV:** Includes `CURRENT TENANTS` / `FORMER TENANTS` sections, `Period = <Month>` metadata, and numbered scheme headers.
2. **Plain Data Export CSV (`CC,Status,Key,...`):** Maps cost-centre codes using the configurable `SCHEMES` dictionary and infers the reporting period from the filename date or folder path.
3. **Headerless Legacy Export (`Key,Tenant Name,Property Address,...`):** Automatically inherits each tenant's scheme and status from the nearest structured month loaded.

## Quick Start

1. Open `RentPulse.html` in Microsoft Edge or Google Chrome (no installation or server required).
2. Click **Open the arrears folder…** to load an entire historical archive, or drag and drop one or more Period Movement CSV files onto the page.
3. Switch between **Dashboard**, **Report**, and **Tenants** using the top bar, and click **Print or save as PDF** to produce the A4 landscape report pack.

## Settings & Customisation

- **In-app Settings:** Configure Red (default £3,000), Amber (default £1,000), and Watch List (default £1,500) thresholds, and classify any scheme as **Permanent**, **Hostel**, or **Leave out**. Preferences are saved locally in the browser.
- **Default classification rules:** Edit `DEFAULT_HOSTEL` (`/hostel|lodge/i`), `DEFAULT_EXCLUDE` (`/suspense|archived|obsolete/i`), and `SCHEMES` in `source/arrears-report.src.html`.
- **Logos (optional):** Place `brand_logo_dark.png` and `brand_logo_white.png` in `source/branding/` (or pass `-BrandDir <path>`). If omitted, clean inline SVG wordmarks are embedded automatically.
- **Rebuild the standalone HTML file:**

```powershell
powershell -ExecutionPolicy Bypass -File .\source\build.ps1
```

## Privacy & Security

- All CSV files are parsed strictly in-memory on the local computer; no tenant or financial data is uploaded or written into the HTML file.
- Closing the browser tab clears all loaded ledger data.
- Only user settings, theme preference, and (in Chromium browsers) the optional read-only directory handle are remembered locally.

---

Designed & built by [Yafa Studio](https://yafastudio.com)
