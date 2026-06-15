# care-rights-navigator-regulations

Static CDN (GitHub Pages) for the California regulation snapshots used by the
**Care Rights Navigator** iOS app.

The app fetches `v1/manifest.json`, then lazily downloads each PDF and verifies
it with SHA-256 before trusting it. Regulations are background support and
confidence — never the primary interface, and never legal advice.

```
v1/
  manifest.json     # the index the app reads (schema in the app's setup.md)
  pdfs/             # curated regulation PDFs (added during curation)
tools/
  compute-sha256.sh # prints sha256 for each PDF, to fill the manifest
CURATION.md         # per-snapshot source, description, and review status
```

Manifest URL (once GitHub Pages is enabled):
`https://mntraai.github.io/care-rights-navigator-regulations/v1/manifest.json`

See `CURATION.md` for how snapshots are sourced and verified.
