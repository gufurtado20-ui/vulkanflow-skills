#!/usr/bin/env bash
# Instala as skills do VulkanFlow em ~/.claude/skills/
# Uso: curl -fsSL https://raw.githubusercontent.com/gufurtado20-ui/vulkanflow-skills/main/install.sh | bash
set -euo pipefail

REPO_URL="${VF_SKILLS_REPO:-https://github.com/gufurtado20-ui/vulkanflow-skills.git}"
TARGET="${HOME}/.claude/skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "→ Baixando skills de $REPO_URL..."
git clone --depth 1 "$REPO_URL" "$TMP/repo" >/dev/null 2>&1

mkdir -p "$TARGET"

# Copia toda skill (diretório top-level que não começa com . e não é install.sh/README.md)
for dir in "$TMP/repo"/*/; do
  name="$(basename "$dir")"
  case "$name" in
    .*|node_modules) continue ;;
  esac
  if [ -f "$dir/SKILL.md" ] || [ -f "$dir/skill.md" ]; then
    echo "→ Instalando skill: $name"
    rm -rf "$TARGET/$name"
    cp -r "$dir" "$TARGET/$name"
  fi
done

echo ""
echo "✓ Skills instaladas em $TARGET"
echo ""
echo "Próximos passos:"
echo "  1. Gere um API token em https://vulkanflow.com.br/settings"
echo "  2. Exporte no shell:"
echo "       export VF_TOKEN='afk_...'"
echo "       export VF_API='https://vulkanflow.com.br/api'"
echo "  3. No Claude Code, peça: \"criar agente agentflow para X\" ou \"diagnosticar agente Y\""
