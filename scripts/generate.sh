#!/usr/bin/env bash
# generate.sh — Generate CV PDF from HTML template
# Uses Puppeteer if installed, or system Chrome/Chromium headless directly
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$DIR")"
TEMPLATE="$PROJECT_DIR/template/cv.html"
OUTPUT_DIR="$PROJECT_DIR/output"
OUTPUT_PDF="$OUTPUT_DIR/CV_Abdan_Zam_Zam_Ramadhan.pdf"
ROOT_PDF="$PROJECT_DIR/CV_Abdan_Zam_Zam_Ramadhan.pdf"

GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}📄 Generating CV PDF...${NC}"
mkdir -p "$OUTPUT_DIR"

generate_with_puppeteer() {
  node -e "
  const puppeteer = require('puppeteer');
  const fs = require('fs');
  (async () => {
    const browser = await puppeteer.launch({
      headless: 'new',
      args: ['--no-sandbox', '--disable-setuid-sandbox']
    });
    const page = await browser.newPage();
    const html = fs.readFileSync(process.argv[1], 'utf-8');
    await page.setContent(html, { waitUntil: 'networkidle0' });
    await page.evaluate(() => document.fonts.ready);
    await new Promise(r => setTimeout(r, 500));
    await page.pdf({
      path: process.argv[2],
      format: 'A4',
      printBackground: true,
      margin: { top: '0mm', bottom: '0mm', left: '0mm', right: '0mm' },
      preferCSSPageSize: true,
    });
    await browser.close();
  })();
  " "$TEMPLATE" "$OUTPUT_PDF"
}

find_chrome() {
  for bin in google-chrome chromium chromium-browser; do
    if command -v "$bin" &> /dev/null; then
      echo "$bin"
      return 0
    fi
  done
  return 1
}

if command -v node &> /dev/null && node -e "require.resolve('puppeteer')" &> /dev/null; then
  generate_with_puppeteer
elif CHROME_BIN="$(find_chrome)"; then
  "$CHROME_BIN" \
    --headless=new \
    --no-sandbox \
    --disable-gpu \
    --no-pdf-header-footer \
    --virtual-time-budget=5000 \
    --print-to-pdf="$OUTPUT_PDF" \
    "file://$TEMPLATE"
elif command -v node &> /dev/null && command -v npm &> /dev/null; then
  echo "⚠️  Puppeteer & Chrome not found. Installing puppeteer..."
  cd "$PROJECT_DIR"
  npm init -y --silent 2>/dev/null
  npm install puppeteer --save-dev 2>&1 | tail -2
  generate_with_puppeteer
else
  echo "❌ Either Puppeteer (Node.js) or Chrome/Chromium is required."
  exit 1
fi

cp "$OUTPUT_PDF" "$ROOT_PDF"

SIZE_KB=$(awk "BEGIN { printf \"%.1f\", $(wc -c < "$OUTPUT_PDF") / 1024 }")
echo "✅ PDF generated successfully!"
echo "   📍 $OUTPUT_PDF ($SIZE_KB KB)"
echo "   📍 $ROOT_PDF (synced)"
echo -e "${GREEN}✅ Done!${NC}"
