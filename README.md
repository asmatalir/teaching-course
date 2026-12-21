# Teaching Course — PDF builder (works from any device, laptop off)

Teaching-doc project for the SQL → C# → Web API → Angular course.
Full curriculum context is in [`Teaching_Course_Handoff.md`](./Teaching_Course_Handoff.md).

## How it works (cloud auto-render)

```
 write/edit HTML in html/   ──push──►   GitHub Actions renders in the cloud
                                          │
                                          ├─ commits PDFs into outputs/  (download from github.com)
                                          └─ also saves them as a run "Artifact"
```

You never need this laptop on. The rendering runs on GitHub's servers.

## Make a PDF from any device

1. Get the HTML doc into `html/<Name>.html`:
   - **From a phone/other PC:** open the repo on github.com → `html/` → **Add file** (or edit), paste the HTML, **Commit**.
   - **With Claude's help:** open [claude.ai/code](https://claude.ai/code), pick this repo, ask it to build the next doc — it writes the HTML and commits it.
2. The **Render teaching PDFs** Action runs automatically. Watch it on the repo's **Actions** tab.
3. Get the PDF: it's committed into **`outputs/<Name>.pdf`** (open on github.com, Download), or grab the **teaching-pdfs** artifact from the Action run.

To re-render everything manually: **Actions → Render teaching PDFs → Run workflow**.

## Local building (optional, only when this laptop is on)

```bash
./render.sh <Name>      # html/<Name>.html -> outputs/<Name>.pdf  (uses local Chrome)
```
See [`SETUP.md`](./SETUP.md) for the local-environment notes.

## House style
Angular phase = red `#c0392b`, dark code blocks, example-heavy / minimal theory, C# parallel +
interview callouts, no "Day X" labels in student-facing content. Details in the handoff, §2.

## Next doc to build
**Day 11 — Lifecycle Hooks** (handoff §9).
