#!/bin/bash
# SkillFlow — Script para reservar todos os pacotes npm
# Execute no seu Mac após npm login
#
# Uso:
#   npm login              # (se ainda não estiver logado)
#   chmod +x publish-all.sh
#   ./publish-all.sh

set -e

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo ""
echo "╔══════════════════════════════════════════╗"
echo "║  SkillFlow — Reservando pacotes npm      ║"
echo "║  By Fluity Agents                        ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# Verificar npm login
echo -e "${YELLOW}Verificando npm login...${NC}"
NPM_USER=$(npm whoami 2>/dev/null || true)
if [ -z "$NPM_USER" ]; then
  echo -e "${RED}✗ Você não está logado no npm.${NC}"
  echo "  Execute: npm login"
  exit 1
fi
echo -e "${GREEN}✓ Logado como: $NPM_USER${NC}"
echo ""

# Criar org @skillflow no npm (se não existir)
echo -e "${YELLOW}Criando org @skillflow no npm...${NC}"
npm org create skillflow "$NPM_USER" 2>/dev/null && \
  echo -e "${GREEN}✓ Org @skillflow criada${NC}" || \
  echo -e "${YELLOW}⚠ Org @skillflow já existe ou não foi possível criar (verifique manualmente em npmjs.com/org/skillflow)${NC}"
echo ""

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PACKAGES_DIR="$SCRIPT_DIR/../packages"
PACKAGE_DIRS=("skillflow" "core" "mcp" "cli" "dashboard")
SUCCESS=0
FAIL=0

for pkg in "${PACKAGE_DIRS[@]}"; do
  PKG_DIR="$PACKAGES_DIR/$pkg"
  PKG_NAME=$(node -e "console.log(require('$PKG_DIR/package.json').name)")

  echo -e "${YELLOW}Publicando $PKG_NAME@0.0.1...${NC}"

  cd "$PKG_DIR"
  if npm publish --access public 2>&1; then
    echo -e "${GREEN}✓ $PKG_NAME publicado com sucesso!${NC}"
    ((SUCCESS++))
  else
    echo -e "${RED}✗ Falha ao publicar $PKG_NAME${NC}"
    ((FAIL++))
  fi
  echo ""
done

echo "══════════════════════════════════════════"
echo -e "${GREEN}Sucesso: $SUCCESS${NC}  ${RED}Falha: $FAIL${NC}"
echo "══════════════════════════════════════════"
echo ""

if [ $SUCCESS -gt 0 ]; then
  echo "Verifique seus pacotes em:"
  echo "  https://www.npmjs.com/package/skillflow"
  echo "  https://www.npmjs.com/package/@skillflow/core"
  echo "  https://www.npmjs.com/package/@skillflow/mcp"
  echo "  https://www.npmjs.com/package/@skillflow/cli"
  echo "  https://www.npmjs.com/package/@skillflow/dashboard"
  echo ""
  echo "GitHub: https://github.com/MAUGUS2/skillflow"
fi