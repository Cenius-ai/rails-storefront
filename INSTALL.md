# SimpleStore — Installation Guide

## One-command setup

```bash
bash install.sh
```

This single command does everything:

1. **Installs Ruby gems** via Bundler
2. **Downloads fonts** — Instrument Serif (display) and Geist (body) from Google Fonts (woff2)
3. **Creates the SQLite database** and runs migrations
4. **Seeds demo data** — 8 products across Books, Kitchen, and Pantry categories

The script is **idempotent** — safe to re-run. It checks before downloading fonts and uses `find_or_create_by!` for seed data.

## What you need

| Dependency | Minimum version |
|---|---|
| Ruby | 3.3 |
| Bundler | 2.5 |
| SQLite | 3.8 |

All three come pre-installed on the build image.

## After install

```bash
bundle exec rails server -b 0.0.0.0 -p 3000
```

No `.env` file needed. The app ships with development defaults.

## Troubleshooting

| Problem | Fix |
|---|---|
| `Could not find font URL` during install | Font download failed — the app falls back to system serif/sans-serif fonts. Still works. |
| Port 3000 already in use | Kill the old process: `pkill -f "rails server"` then retry |
| Database locked | Delete `db/development.sqlite3` and re-run `bash install.sh` |
