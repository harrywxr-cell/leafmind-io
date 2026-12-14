#!/bin/sh
# 重新加密 src/ 下的页面到 docs/。密码在本机 .password（不进仓库）。
set -e
cd "$(dirname "$0")/src"
npx -y staticrypt@3.5.4 meeting-speaking.html -p "$(cat ../.password)" --short --remember 30 -d ../docs \
  --template-title "LeafMind" --template-instructions "请输入访问密码" --template-placeholder "密码" \
  --template-button "打开" --template-remember "30 天内记住我" --template-error "密码不对"
mv ../docs/meeting-speaking.html ../docs/index.html
