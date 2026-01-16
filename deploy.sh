#!/bin/bash
# deploy.sh — Bygg och deploya HKK Dashboard till GitHub Pages
# Användning: ./deploy.sh

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_DIR="/Users/hakankarlsson/Library/CloudStorage/GoogleDrive-hlg.karlsson@gmail.com/Min enhet/🌎GAIA/Teachiq-KM/Analys_HKK_KM"

# Läs lösenord från lokal fil (inte versionshanterad)
if [[ -f "$SCRIPT_DIR/.password" ]]; then
    PASSWORD=$(cat "$SCRIPT_DIR/.password")
else
    echo "❌ Ingen lösenordsfil hittad!"
    echo "   Skapa filen .password med lösenordet."
    exit 1
fi

echo "📦 Kopierar dashboard-filer..."
cp "$SOURCE_DIR/dashboard.html" "$SCRIPT_DIR/index.html"
cp "$SOURCE_DIR/dashboard_tasks.js" "$SCRIPT_DIR/"
cp "$SOURCE_DIR/tasks_full_data.js" "$SCRIPT_DIR/"

echo "🔐 Krypterar dashboard med StatiCrypt..."
staticrypt "$SCRIPT_DIR/index.html" \
    -p "$PASSWORD" \
    -o "$SCRIPT_DIR/index.html" \
    --template-title "HKK Dashboard — Logga in" \
    --template-instructions "Ange lösenord för att komma åt HKK-dashboarden" \
    --template-button "Logga in" \
    --directory .

echo "📤 Pushar till GitHub..."
cd "$SCRIPT_DIR"
git add .
git commit -m "Dashboard update $(date +%Y-%m-%d)" || echo "Inga ändringar att committa"
git push origin main

echo "✅ Klar! Dashboarden är tillgänglig på din GitHub Pages URL."
