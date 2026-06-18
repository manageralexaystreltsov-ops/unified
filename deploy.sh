#!/bin/bash
# Деплой unified репозитория на GitHub Pages
# Использование: ./deploy.sh [repo-name] [github-user]
set -euo pipefail

REPO="${1:-unified-portal}"
USER="${2:-finmanager063-design}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

echo "═══════════════════════════════════════"
echo "  Unified Portal — Deploy"
echo "═══════════════════════════════════════"
echo ""

# 1. Сборка ARDFM (если есть исходники и node_modules)
if [ -d "ardfm-src/node_modules" ]; then
  echo "▸ Сборка ARDFM портала..."
  cd ardfm-src
  GITHUB_PAGES=true NEXT_PUBLIC_SITE_URL="https://${USER}.github.io/${REPO}" npm run build
  cd "$ROOT"
  rm -rf ardfm
  cp -r ardfm-src/out ardfm
  echo "  ✓ ARDFM собран"
else
  echo "▸ ARDFM: используем предсобранные файлы"
fi

# 2. Git init
if ! git rev-parse --git-dir >/dev/null 2>&1; then
  git init
  git branch -M main
fi

# 3. Git remote
if ! git remote get-url origin >/dev/null 2>&1; then
  if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
    gh repo create "$REPO" --public --source=. --remote=origin --push 2>/dev/null || true
  else
    git remote add origin "git@github.com:${USER}/${REPO}.git"
  fi
fi

# 4. Push
git add -A
if ! git diff --staged --quiet; then
  git commit -m "Update portal $(date +%Y-%m-%d)"
fi
git push -u origin main

echo ""
echo "═══════════════════════════════════════"
echo "  ✓ Деплой завершён!"
echo "═══════════════════════════════════════"
echo ""
echo "  Сайт:     https://${USER}.github.io/${REPO}/"
echo "  Юрист:    https://${USER}.github.io/${REPO}/lawyer/"
echo "  Документы: https://${USER}.github.io/${REPO}/hrl/"
echo "  Пособия:  https://${USER}.github.io/${REPO}/docs/"
echo ""
echo "  Включите GitHub Pages:"
echo "  https://github.com/${USER}/${REPO}/settings/pages"
echo "  Source: GitHub Actions (или branch main, folder /)"
