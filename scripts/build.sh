#!/usr/bin/env bash
# Builds web/index.html (installable web app) from app/church-ledger.html.
set -euo pipefail
cd "$(dirname "$0")/.."
{
  cat <<'HEAD'
<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<meta name="theme-color" content="#7a2338">
<meta name="apple-mobile-web-app-capable" content="yes">
<meta name="apple-mobile-web-app-title" content="Church Ledger">
<link rel="manifest" href="manifest.webmanifest">
<link rel="icon" href="icon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="icon-192.png">
@@FIREBASE@@
<style>:root{padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}[hidden]{display:none!important}img{max-width:100%}</style>
</head>
<body>
HEAD
  cat app/church-ledger.html
  cat <<'TAIL'
<script>
if ("serviceWorker" in navigator && location.protocol !== "file:") {
  window.addEventListener("load", () => navigator.serviceWorker.register("sw.js").catch(() => {}));
}
</script>
</body>
</html>
TAIL
} > web/app.tmp
# index.html: hosted build (uses Firebase when web/firebase-config.js has a config)
sed 's#@@FIREBASE@@#<script src="firebase-config.js"></script>#' web/app.tmp > web/index.html
# standalone.html: single-file copy that saves on the device (used for "app copy with data")
sed 's#@@FIREBASE@@##' web/app.tmp > web/standalone.html
rm web/app.tmp
echo "Built web/index.html and web/standalone.html"
