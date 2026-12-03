#!/bin/sh
# Copies the full Brand Hub (site/) to /preview on the live coming-soon site, so it can be shared
# privately (lenders, partners) before launch. Hidden from search engines and marked as a preview.
set -e
rm -rf coming-soon/preview
mkdir -p coming-soon/preview
cp site/index.html site/favicon.svg site/apple-touch-icon.png coming-soon/preview/
BANNER='<div style="background:#7C47B8;color:#fff;text-align:center;padding:.6rem 16px;font:600 14px/1.45 system-ui,-apple-system,sans-serif">Preview of the full StarWoven Designs website, launching soon. Products and prices shown are examples, and ordering opens at launch. Shop now on <a href="https://www.etsy.com/shop/StarWovenDesignsCo" style="color:#fff">Etsy</a>.</div>'
sed -i 's#<head>#<head>\n<meta name="robots" content="noindex, nofollow">#' coming-soon/preview/index.html
sed -i "s|<body>|<body>\n$BANNER|" coming-soon/preview/index.html
echo "Preview built at coming-soon/preview/"
