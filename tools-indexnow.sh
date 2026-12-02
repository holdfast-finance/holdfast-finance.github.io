#!/bin/sh
# Ping IndexNow (Bing, Yandex, Seznam, Naver share it) after a deploy.
# Usage: sh tools-indexnow.sh   — submits every <loc> in sitemap.xml.
KEY=f1f6f17bbdfcc539fdf0534ada2dd13d
URLS=$(grep -o '<loc>[^<]*' sitemap.xml | sed 's/<loc>//' | sed 's/.*/"&"/' | paste -sd, -)
curl -s -o /dev/null -w "IndexNow: %{http_code}\n" -H 'Content-Type: application/json; charset=utf-8' \
  -d "{\"host\":\"holdfastfinance.app\",\"key\":\"$KEY\",\"keyLocation\":\"https://holdfastfinance.app/$KEY.txt\",\"urlList\":[$URLS]}" \
  https://api.indexnow.org/indexnow
