# ============================================================
#  push.ps1 — Pousse uniquement le CODE du theme
#  (sans ecraser les reglages faits dans le Theme Editor)
#  >> Remplace VOTRE-STORE par le handle de ta boutique gym <<
# ============================================================

$store = "VOTRE-STORE"

Write-Host "Push du code vers $store (contenu editeur preserve)..." -ForegroundColor Cyan

shopify theme push --store=$store `
  --ignore="templates/*.json" `
  --ignore="config/settings_data.json" `
  --ignore="sections/*.json"

Write-Host "Termine. Tes reglages Theme Editor sont intacts." -ForegroundColor Green
