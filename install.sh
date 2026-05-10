#!/usr/bin/env bash
# Squad de Trafego Pago — Instalador (Linux / Mac / WSL)
# Uso: bash install.sh [diretorio-destino]

set -euo pipefail

REPO="IN37-ui/squad-trafego-pago"
TARGET_DIR="${1:-squad-trafego-pago}"

echo ""
echo "============================================="
echo " Squad de Trafego Pago — Instalador"
echo "============================================="
echo ""

# --- 1. Pre-checagens ----------------------------
need() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "[ERR] $1 nao encontrado."
    echo "      $2"
    return 1
  fi
}

need git "Instale em: https://git-scm.com" || exit 1

USE_GH=true
if ! command -v gh >/dev/null 2>&1; then
  echo "[!] GitHub CLI (gh) nao encontrado."
  echo "    Recomendado instalar em: https://cli.github.com"
  echo "    Sem o gh, voce vai precisar de um Personal Access Token."
  read -r -p "    Continuar com HTTPS basico? [s/N] " ans
  case "$ans" in
    s|S|sim|SIM) USE_GH=false ;;
    *) exit 1 ;;
  esac
fi

if ! command -v claude >/dev/null 2>&1; then
  echo "[!] Claude Code nao encontrado. Apos a instalacao, rode:"
  echo "    npm install -g @anthropic-ai/claude-code"
  echo ""
fi

# --- 2. Autenticacao -----------------------------
if [ "$USE_GH" = true ]; then
  if ! gh auth status >/dev/null 2>&1; then
    echo "[..] Autenticando no GitHub via gh CLI..."
    gh auth login
  else
    echo "[OK] gh CLI ja autenticado: $(gh api user --jq .login)"
  fi
fi

# --- 3. Destino ----------------------------------
if [ -e "$TARGET_DIR" ]; then
  echo "[ERR] Diretorio '$TARGET_DIR' ja existe. Remova ou use outro nome."
  exit 1
fi

# --- 4. Clone ------------------------------------
echo "[..] Clonando $REPO -> $TARGET_DIR"
if [ "$USE_GH" = true ]; then
  gh repo clone "$REPO" "$TARGET_DIR"
else
  git clone "https://github.com/$REPO.git" "$TARGET_DIR"
fi

# --- 5. Pos-instalacao ---------------------------
cd "$TARGET_DIR"
echo ""
echo "[OK] Squad instalado em: $(pwd)"
echo ""
echo "Proximos passos:"
echo "  cd $TARGET_DIR"
echo "  claude"
echo ""
echo "Para atualizar futuramente: git pull"
echo ""