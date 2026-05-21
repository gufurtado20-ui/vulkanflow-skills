# vulkanflow-skills

Skills do Claude Code pra operar agentes do [VulkanFlow](https://vulkanflow.com.br) direto do terminal — criar agente, conectar canal, criar intenção, diagnosticar, tudo via API REST do produto.

## Instalação (one-liner)

```bash
curl -fsSL https://raw.githubusercontent.com/gufurtado20-ui/vulkanflow-skills/main/install.sh | bash
```

O script clona o repo, copia cada skill pra `~/.claude/skills/<nome>/` e te mostra os próximos passos.

## Pré-requisitos

- [Claude Code](https://claude.com/claude-code) instalado
- Conta no VulkanFlow (https://vulkanflow.com.br) com workspace e cartão cadastrados
- API token: gere em `https://vulkanflow.com.br/settings` (seção "API Tokens"), escopo `FULL`

## Uso

Depois de instalar, exporta as variáveis e abre o Claude Code:

```bash
export VF_TOKEN='afk_xxxxxxxxxxxxxxxx'
export VF_API='https://vulkanflow.com.br/api'
claude
```

E aí pede em linguagem natural — a skill se ativa automaticamente:

- "criar um agente de agendamento pra clínica X"
- "conectar um WhatsApp Z-API no agente Y"
- "criar intenção pra agendar consulta que dispara webhook do n8n"
- "diagnosticar por que o agente Y não tá respondendo"

## Skills incluídas

| Skill | O que faz |
|-------|-----------|
| `agentflow-creator` | Cria agentes, conecta canais (WhatsApp Z-API/Meta, Instagram, Web Widget), configura intenções e webhooks, roda sandbox de teste, diagnostica problemas |

## Atualizar

Roda o `install.sh` de novo — sobrescreve com a versão mais recente do repo.

## Suporte

Bug ou dúvida? Abre issue: https://github.com/gufurtado20-ui/vulkanflow-skills/issues

Ou usa o Supervisor IA dentro da plataforma (botão sparkles canto inferior direito) — pra edição conversacional sem terminal.
