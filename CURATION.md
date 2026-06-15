# Curation log — Care Rights Navigator regulations

This repo is the static CDN (GitHub Pages) for Care Rights Navigator's California
regulation snapshots. The app reads `v1/manifest.json`, then lazily downloads
each PDF and verifies it against the `sha256` in the manifest.

## How a snapshot is curated

1. Find the **official California source** (CDSS MPP/ACL, leginfo for W&I code,
   CCR for Title 17, DDS for directives).
2. Save the canonical document as a PDF into `v1/pdfs/<slug>.pdf`.
3. Compute its SHA-256: `tools/compute-sha256.sh` (prints `sha256  filename`).
4. Paste that hash into the snapshot's `sha256` field in `v1/manifest.json`.
5. Write a **plain-language description** — what a caregiver would understand,
   never a legal citation. Record it below with a review status.

> The `plainLanguageDesc` field is the ONLY regulation text users see in the app.
> Keep it warm and plain. The PDF's full text is used silently for AI context.

## Status

All ten snapshots below have curated metadata + plain-language descriptions and
an official source URL. The **PDF binaries and their real SHA-256 values are
still pending** — they must be downloaded from the official sources and hashed
(steps 2–4 above), then the `sha256: "PENDING"` placeholders replaced. PDFs are
not committed to git history until then.

---

## IHSS — California IHSS Regulations

| Code section | Plain-language description | Source | PDF | SHA-256 | Review |
|---|---|---|---|---|---|
| MPP 30-763 | What kinds of help IHSS can pay for at home | CDSS Social Services Regulations (MPP Div. 30) | pending | PENDING | desc ✓, PDF pending |
| MPP 30-757 | How your hours are decided, and what the assessment should reflect | CDSS Social Services Regulations (MPP Div. 30) | pending | PENDING | desc ✓, PDF pending |
| W&I 12300-12317 | Your right to in-home care, and who qualifies | leginfo.legislature.ca.gov (WIC §12300 et seq.) | pending | PENDING | desc ✓, PDF pending |
| ACL 19-108 | How counties are told to assess IHSS needs fairly | CDSS All County Letters (2019) | pending | PENDING | desc ✓, PDF pending |
| MPP 22-072 | What evidence you can bring to a hearing, and how it's used | CDSS Social Services Regulations (MPP Div. 22, State Hearings) | pending | PENDING | desc ✓, PDF pending |

## Regional Center — California Regional Center Regulations

| Code section | Plain-language description | Source | PDF | SHA-256 | Review |
|---|---|---|---|---|---|
| W&I 4500-4519 | Your loved one's rights to services under the Lanterman Act | leginfo.legislature.ca.gov (WIC §4500 et seq.) | pending | PENDING | desc ✓, PDF pending |
| Title 17 CCR 50000+ | The standards regional centers follow for services | CCR Title 17 (govt.westlaw.com/calregs) | pending | PENDING | desc ✓, PDF pending |
| DDS Service Standards | What the state expects regional centers to provide | dds.ca.gov (Regional Centers) | pending | PENDING | desc ✓, PDF pending |
| W&I 4701 | Your right to a fair hearing if services are denied or changed | leginfo.legislature.ca.gov (WIC §4701) | pending | PENDING | desc ✓, PDF pending |
| W&I 4646 | How the IPP is built around your loved one's needs and choices | leginfo.legislature.ca.gov (WIC §4646) | pending | PENDING | desc ✓, PDF pending |

## CDSS Hearing — California Fair Hearing Regulations

| Code section | Plain-language description | Source | PDF | SHA-256 | Review |
|---|---|---|---|---|---|
| MPP 22-001 | What your rights are at a fair hearing | CDSS State Hearings | pending | PENDING | desc ✓, PDF pending |
| MPP 22-072 | What evidence you can bring to a hearing, and how it's used | CDSS State Hearings | pending | PENDING | desc ✓, PDF pending |
| MPP 22-074 | Your right to ask for more time before a hearing | CDSS State Hearings | pending | PENDING | desc ✓, PDF pending |
| W&I 10950-10960 | How fair hearings work, from start to finish | leginfo.legislature.ca.gov (WIC §10950 et seq.) | pending | PENDING | desc ✓, PDF pending |
| ACL Hearing Timelines | How quickly a hearing and its decision should happen | CDSS All County Letters (verify exact ACL number) | pending | PENDING | desc ✓, ACL # + PDF pending |

## IEP — California Special Education (IEP) Regulations

| Code section | Plain-language description | Source | PDF | SHA-256 | Review |
|---|---|---|---|---|---|
| IDEA 1415 | The protections you and your child have in the IEP process | sites.ed.gov/idea (20 U.S.C. §1415) | pending | PENDING | desc ✓, PDF pending |
| Cal Ed 56000-56050 | Your child's right to special education in California | leginfo.legislature.ca.gov (EDC §56000 et seq.) | pending | PENDING | desc ✓, PDF pending |
| Cal Ed 56341 | Who takes part in your child's IEP meeting | leginfo.legislature.ca.gov (EDC §56341) | pending | PENDING | desc ✓, PDF pending |
| IEP Due Process Timelines | The timelines for asking for a due process hearing | leginfo.legislature.ca.gov (EDC §56505) | pending | PENDING | desc ✓, PDF pending |
| CDE Special Education Rights | A plain-language guide to your special education rights | cde.ca.gov (Procedural Safeguards) | pending | PENDING | desc ✓, PDF pending |

---

## Deploy

1. Download the ten PDFs into `v1/pdfs/`, run `tools/compute-sha256.sh`, and fill
   in the `sha256` values in `v1/manifest.json`.
2. Commit and push.
3. Enable **GitHub Pages** for this repo (Settings → Pages → deploy from the
   default branch, root). The manifest will then be live at the manifest URL.
