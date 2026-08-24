#!/usr/bin/env bash
set -euo pipefail

echo "=== SimpleStore: Install ==="

# 1. Install Ruby dependencies
echo "→ Installing gems..."
bundle install --quiet

# 2. Download fonts (Instrument Serif + Geist from Google Fonts)
FONTS_DIR="app/assets/fonts"
mkdir -p "$FONTS_DIR"

UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

download_font_variant() {
  local family="$1"
  local spec="$2"
  local outname="$3"

  if [ -f "$FONTS_DIR/${outname}" ]; then
    echo "  ✓ ${outname} already present"
    return
  fi

  echo "→ Downloading ${outname}..."
  local url="https://fonts.googleapis.com/css2?family=${family}:${spec}"
  local css
  css=$(curl -sS -A "$UA" "$url" 2>/dev/null || true)

  # Grab the last src URL (usually the latin subset, which has no unicode-range)
  local font_url
  font_url=$(echo "$css" | grep -oP 'src:\s*url\(\K[^)]+' | tail -1 || true)

  if [ -z "$font_url" ]; then
    font_url=$(echo "$css" | grep -oP 'url\(\K[^)]+' | head -1 || true)
  fi

  if [ -n "$font_url" ]; then
    curl -sS -L -A "$UA" -o "$FONTS_DIR/${outname}" "$font_url"
    echo "  ✓ Downloaded ${outname}"
  else
    echo "  ⚠ Could not find font URL for ${outname} — using system fallback"
  fi
}

# Download each font variant individually for correct matching
download_font_variant "Instrument+Serif" "ital,wght@0,400" "InstrumentSerif-Regular.woff2"
download_font_variant "Instrument+Serif" "ital,wght@1,400" "InstrumentSerif-Italic.woff2"
download_font_variant "Geist" "wght@400" "Geist-Regular.woff2"
download_font_variant "Geist" "wght@500" "Geist-Medium.woff2"
download_font_variant "Geist" "wght@600" "Geist-SemiBold.woff2"

# 3. Database setup (idempotent)
echo "→ Setting up database..."
ruby bin/rails db:prepare 2>&1
ruby bin/rails db:seed 2>&1

echo ""
echo "=== Setup complete ==="
echo "Run: bundle exec rails server -b 0.0.0.0 -p 3000"
