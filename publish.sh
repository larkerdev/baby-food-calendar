#!/usr/bin/env bash
# 同步单文件产物为线上入口 index.html，并提交推送到 GitHub
set -e
cd "$(dirname "$0")"

cp -f 辅食日历.html index.html
git add -A
if git diff --cached --quiet; then
  echo "没有改动，跳过提交"
else
  git commit -m "deploy: $(date '+%Y-%m-%d %H:%M')"
fi
git push origin main
echo "已推送：https://penship2026.github.io/baby-food-calendar/"
