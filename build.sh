#!/bin/sh
# 重新加密页面到 docs/。原文和密码都在仓库外：$SRC（默认 ~/codex/leafmind-io-src），不进 git。
set -e
OUT="$(cd "$(dirname "$0")" && pwd)/docs"
SRC="${SRC:-/home/harry/codex/leafmind-io-src}"
cd "$SRC"
npx -y staticrypt@3.5.4 meeting-speaking.html -p "$(cat .password)" --short --remember 30 -d "$OUT" \
  --template-title "LeafMind" --template-instructions "请输入访问密码" --template-placeholder "密码" \
  --template-button "打开" --template-remember "30 天内记住我" --template-error "密码不对"
mv "$OUT/meeting-speaking.html" "$OUT/index.html"
