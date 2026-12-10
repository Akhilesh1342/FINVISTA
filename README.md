# FINVISTA — Offline Finance Management System

Version 1.0 · Local-first reference implementation

## 1. What is included

- FastAPI application serves the complete frontend and backend from one local server.
- SQLite database with users, roles, documents, bills and audit logs.
- Roles: Admin, Finance Officer and Viewer.
- Upload support: PDF, XLSX/XLSM, CSV, DOCX, PNG, JPG/JPEG, TIFF.
- PDF text extraction using PyMuPDF; scanned PDF/image OCR through Tesseract when installed.
- Excel/CSV table parsing and candidate bill extraction.
- Dashboard KPIs, monthly trend, status chart and department comparison.
- Bill review/edit workflow, CSV export, local assistant and optional local Ollama connection.
- Dark/light theme.

**Important:** This is a functional starter implementation, not a certified defence finance system. The included extraction rules are heuristic. Extracted financial records must be checked against the source document before approval or official use.

## 2. Requirements

- Windows 10/11 or a supported Linux distribution.
- Python 3.10–3.12 (64-bit recommended).
- 8 GB RAM minimum; 16 GB recommended.
- For scanned PDFs/images: Tesseract OCR installed locally, including the required language data.
- Optional local LLM: Ollama and a model approved by your organisation. 8 GB machines should use a small quantised model; LLM use is optional.

No Node.js, cloud account, remote API, CDN or internet connection is needed at runtime.

## 3. First run on a connected staging PC

Only do this on a computer approved to download and prepare software. Never connect a defence networked machine to the internet to install dependencies.

1. Install Python 3.10–3.12.
2. Run `prepare_wheelhouse_online_once.bat`.
3. Copy the entire FINVISTA folder, including `wheelhouse`, to approved transfer media.
4. Scan and transfer it under your organisation's removable-media process.
5. On the offline target PC, open the FINVISTA folder and run `run_windows.bat`.

The wheelhouse must be built for the target OS, Python version and CPU architecture. If the target environment differs, prepare the wheelhouse on a matching staging machine.

## 4. Install/run without internet

If a wheelhouse is already supplied:

```powershell
py -3 -m venv .venv
.venv\Scripts\activate
python -m pip install --no-index --find-links wheelhouse -r requirements.txt
$env:FINVISTA_SECRET = "replace-with-a-long-random-secret"
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

Open `http://127.0.0.1:8000`.

For a Linux host:

```bash
python3 -m venv .venv
. .venv/bin/activate
pip install --no-index --find-links wheelhouse -r requirements.txt
export FINVISTA_SECRET='replace-with-a-long-random-secret'
uvicorn app.main:app --host 127.0.0.1 --port 8000
```

## 5. Internal LAN deployment

Run `run_lan_windows.bat` on the designated host, or:

```powershell
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000
```

Find the host's approved internal IP address, for example `10.10.20.15`, and open `http://10.10.20.15:8000` from authorised client PCs.

Before LAN use:
- Obtain IT/security approval and assign a fixed/reserved internal IP.
- Configure host firewall to allow TCP 8000 only from the approved subnet/client group.
- Do not expose this service to Wi-Fi guest networks or the public internet.
- Use a reverse proxy with organisation-approved TLS if credentials or data cross a network.
- Use a managed server account, disk encryption, backups and endpoint protection.
- Do not run multiple independent FINVISTA instances against the same SQLite file.
- For larger multi-user deployments, migrate to PostgreSQL and add a hardened reverse proxy/HTTPS, centralised identity and tested backup/restore.

## 6. Initial login

- Username: `admin`
- Password: `ChangeMe123!`

Immediately use the Change password key icon beside Sign out to set a strong password (minimum 12 characters). Create named administrator accounts for routine use and deactivate the initial account as permitted by your local policy. Set `FINVISTA_SECRET` to a long random value before deployment. The sample batch scripts use a placeholder and must be edited.

## 7. OCR setup

Install Tesseract OCR and the required language data from an approved offline package source. Ensure `tesseract.exe` is available in PATH. Verify with:

```powershell
tesseract --version
```

If Tesseract is not available, searchable/digital PDFs, Excel, CSV and DOCX continue to work. Scanned documents may show `Needs OCR` or contain no extracted text.

## 8. Optional local AI model

The built-in assistant answers common questions from the local structured bills database and can search extracted document text. It works without a language model.

For richer natural-language document Q&A:
1. Install Ollama and the approved model on the same offline host using approved installation media.
2. Preload the model on a staging PC or transfer the model files using approved procedures.
3. Verify the local Ollama service is available at `127.0.0.1:11434`.
4. Set `FINVISTA_OLLAMA_MODEL` to the exact locally installed model name, for example `qwen2.5:3b`.
5. Restart FINVISTA.

The app only attempts the loopback address `127.0.0.1`; it does not call a hosted AI API. Model selection and use must be approved for the data classification involved. Small models may be slow on CPU-only office PCs.

## 9. Data locations and backup

- SQLite database: `storage/finvista.db`
- Uploaded documents: `storage/uploads/`
- Exports: `storage/exports/`

Stop the application before taking a simple file-level backup, then copy the database and uploads folder together to an approved encrypted backup destination. Test restoration periodically. For live backups, use SQLite's backup API rather than copying an active database file.

## 10. Current extraction limitations

The starter parser identifies common invoice/bill labels and totals heuristically. Real finance documents vary widely. Before operational use, add:
- Organisation-specific templates and field mappings.
- OCR confidence scoring and page/coordinate-level source citations.
- Reconciliation of subtotals, taxes, grand totals and duplicate invoice IDs.
- Explicit separation of sales, purchases, receipts, payments and passed bills.
- Multi-stage maker-checker approvals and immutable audit records.
- Validation test sets from representative, sanitised documents.
- Retention, archival and deletion policies.

The demo dashboard starts with clearly identifiable sample bills so the charts are populated. Delete the demo rows before production use using an approved database migration/administrative procedure.

## 11. Security notes

This starter includes password hashing, signed session cookies, role checks, file extension allow-listing, upload size limits and basic audit events. It does **not** yet provide production-grade CSRF protection, TLS termination, malware scanning, immutable logs, account lockout, MFA, formal security certification or high-availability service. A defence deployment requires security architecture review, threat modelling, code review, vulnerability assessment and approval by the responsible security authority.

## 12. Troubleshooting

- `No module named ...`: install the matching wheelhouse packages offline.
- OCR gives no text: check Tesseract PATH and language packs; ensure scans are legible.
- Port 8000 busy: use another approved port and update the URL/firewall rule.
- LAN clients cannot connect: check host IP, firewall rule and network segmentation.
- Charts show demo data: the initial sample records are intentional; upload and verify your own test data.
