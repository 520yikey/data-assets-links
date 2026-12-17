#!/usr/bin/env bash
set -euo pipefail

USER="${GITHUB_USER:?请先设置 GITHUB_USER}"
TOKEN="${GITHUB_TOKEN:?请先设置 GITHUB_TOKEN}"
REPO="${REPO_NAME:-data-assets-links}"

echo "==> 初始化仓库"
git init -q -b main 2>/dev/null || { git init -q; git checkout -q -b main; }

echo "==> 配置 git 身份"
git config user.name  "$USER"
git config user.email "$USER@users.noreply.github.com"
echo "_items.json" > .gitignore

echo "=== 创建远端仓库 $USER/$REPO ==="
HTTP=$(curl -s -o /tmp/gh_create.json -w "%{http_code}" \
  -X POST https://api.github.com/user/repos \
  -H "Authorization: Bearer $TOKEN" \
  -H "Accept: application/vnd.github+json" \
  -d "{\"name\":\"$REPO\",\"description\":\"胡云亮 数据资产导论作业链接导航\",\"private\":false,\"auto_init\":false}")
if [ "$HTTP" = "201" ]; then
  echo "仓库创建成功"
elif [ "$HTTP" = "422" ]; then
  echo "仓库已存在，将继续使用"
else
  echo "创建仓库返回 HTTP $HTTP"; cat /tmp/gh_create.json; exit 1
fi

echo "==> 提交文件"
git add -A
git commit -qm "Add link navigation page" || echo "无需提交"

echo "==> 推送到 GitHub"
git remote remove origin 2>/dev/null || true
git remote add origin "https://${USER}:${TOKEN}@github.com/${USER}/${REPO}.git"
git push -q -u origin main
git remote set-url origin "https://github.com/$USER/$REPO.git"

echo "==> 开启 GitHub Pages"
curl -sS -X POST "https://api.github.com/repos/$USER/$REPO/pages" \
  -H "Authorization: Bearer $TOKEN" -H "Accept: application/vnd.github+json" \
  -d '{"source":{"branch":"main","path":"/"}}' > /tmp/pages.json || true

echo ""
echo "================ 完成 ================"
echo "站点地址: https://$USER.github.io/$REPO/"
echo "仓库地址: https://github.com/$USER/$REPO"
