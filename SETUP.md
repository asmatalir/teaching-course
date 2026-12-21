# Local Setup — Teaching Course (ported from claude.ai account)

This project continues the SQL → C# → Web API → Angular teaching-doc work described in
`Teaching_Course_Handoff.md`. It was previously run on a claude.ai sandbox (Linux +
weasyprint + `/mnt/user-data/outputs/`). It now runs locally on Windows.

## What changed from the handoff doc
| Handoff (old account)            | Here (local Windows)                          |
|----------------------------------|-----------------------------------------------|
| Output to `/mnt/user-data/outputs/` | Output to `./outputs/`                      |
| weasyprint (Python) HTML→PDF     | **headless Chrome** HTML→PDF (no Python here) |
| file-send tool                   | PDFs just land in `./outputs/`                |

Everything else in the handoff (house style, theme colours, plan, canonical code) is unchanged.

## Folders
- `html/`    — source HTML for each doc (one file per doc, named like the PDF)
- `outputs/` — rendered PDFs
- `render.sh`— HTML→PDF helper

## Build workflow for each new doc
1. Write the doc as HTML in `html/<Name>.html` (A4 `@page`, Angular red `#c0392b`, dark code blocks — house style per handoff §2).
2. Render:
   ```bash
   ./render.sh <Name>        # html/<Name>.html -> outputs/<Name>.pdf
   ```
   The PDF appears in `outputs/`.

## Renderer notes
- Uses `C:\Program Files\Google\Chrome\Application\chrome.exe` (falls back to Edge).
- `--no-pdf-header-footer` keeps pages clean (no URL/date chrome).
- For page breaks in HTML use `page-break-before: always;` (or `break-before: page;`).
- The `Missing value path ... Extensions` lines Chrome prints are harmless noise.

## Next doc to build
**Day 11 — Lifecycle Hooks** (Angular, College domain) — see handoff §9 and the resume prompt in §10.
