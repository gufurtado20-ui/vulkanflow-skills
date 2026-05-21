# TOP 20 Erros Mais Comuns no GPT Maker

Baseado na analise de 79.000+ mensagens de usuarios reais.

---

## Erros de Configuracao

### 1. Confundir Comportamento com Treinamento
**Erro:** Colocar dados factuais (precos, horarios, enderecos) no campo de comportamento.
**Solucao:** Comportamento = regras e personalidade. Treinamento = informacoes/dados. Separe sempre.

### 2. Nao configurar agrupamento de mensagens
**Erro:** Deixar `messageGroupingTime` como NO_GROUP. Agente responde cada mensagem picotada.
**Solucao:** Configure `messageGroupingTime: "TEN_SEC"` nas settings.

### 3. Usar modelo errado para o caso de uso
**Erro:** Usar GPT_5_MINI ou GPT_4_1_MINI para intencoes complexas, agendamento ou SPIN selling.
**Solucao:** Consulte `model-guide.md`. Para intencoes/webhooks, use no minimo GPT_5. Para SPIN selling ou fluxos multi-step, use CLAUDE_4_5_SONNET.

### 4. Nao ativar restricao de temas
**Erro:** Deixar `limitSubjects: false`. Agente responde sobre qualquer assunto.
**Solucao:** Ative `limitSubjects: true` e treine apenas no escopo da empresa.

### 5. Nao ativar busca inteligente de treinamentos
**Erro:** Deixar `knowledgeByFunction: false`.
**Solucao:** Ative para busca mais precisa: `knowledgeByFunction: true`.

---

## Erros de Treinamento

### 6. Treinar com instrucoes condicionais
**Erro:** "Quando o cliente perguntar sobre precos, diga que o plano custa R$99."
**Solucao:** "O plano Basico custa R$99/mes e inclui 3 usuarios e suporte por email."

### 7. Misturar assuntos no mesmo treinamento
**Erro:** Um treinamento com precos, horarios E politica de devolucao juntos.
**Solucao:** Um treinamento por topico. Produto A = 1 treinamento, Produto B = outro.

### 8. Treinar com site dinamico
**Erro:** Usar tipo WEBSITE para e-commerce, blog ou site com conteudo que muda.
**Solucao:** Use TEXT ou DOCUMENT para conteudo que muda. WEBSITE so para landing pages estaticas.

### 9. Separar dados de um mesmo item
**Erro:** Treinamento 1: "Produto X existe". Treinamento 2: "Produto X custa R$50." IA confunde precos.
**Solucao:** "Produto X e um [descricao]. Custa R$50. Disponivel nas cores azul e vermelho."

### 10. Treinar com PDF contendo tabelas
**Erro:** Importar PDF com tabelas complexas. IA alucina ao interpretar.
**Solucao:** Extraia os dados da tabela e treine como TEXT, um item por treinamento.

---

## Erros de Intencoes

### 11. Adicionar campo "WhatsApp Phone" nos fields
**Erro:** Criar field manual para telefone. Agente pede numero ao cliente desnecessariamente.
**Solucao:** Use a variavel do sistema `contact_phone` em variables, nao nos fields.

### 12. JSON mal formatado no body do webhook
**Erro:** Falta virgulas, chaves ou aspas no requestBody.
**Solucao:** Valide o JSON antes. Use `autoGenerateBody: false` e construa manualmente.

### 13. Nao detalhar QUANDO a intencao deve disparar
**Erro:** Colocar so `description` sem `details`.
**Solucao:** Use `details` para explicar exatamente quando o agente deve acionar: "Use esta intencao quando o cliente confirmar que quer agendar uma consulta e ja tiver fornecido nome e telefone."

### 13b. PUT de intencao apaga o array `fields` (BUG CRITICO)
**Erro:** Fazer PUT para atualizar descricao/details/requestBody sem incluir o array `fields`. O PUT substitui o objeto inteiro — os fields sao silenciosamente apagados.
**Sintoma:** Intencao dispara (aparece no log) mas o webhook nao recebe os parametros esperados (ex: `lead_phone` chega vazio ou ausente). O agente para de mover leads no CRM sem nenhum erro visivel.
**Solucao:** SEMPRE incluir o array `fields` completo no PUT, mesmo que nao vá alterar os fields:
```json
{
  "description": "...",
  "details": "...",
  "requestBody": "...",
  "httpMethod": "POST",
  "url": "...",
  "type": "WEBHOOK",
  "autoGenerateParams": false,
  "autoGenerateBody": false,
  "fields": [
    {
      "name": "Telefone",
      "jsonName": "lead_phone",
      "type": "STRING",
      "description": "Telefone do lead",
      "required": true
    }
  ],
  "headers": [{"name": "X-Api-Key", "value": "..."}]
}
```
**Regra:** Antes de qualquer PUT em intencao, faca GET para pegar os fields atuais e inclua-os no payload.

### 14. Usar modelo barato com intencoes
**Erro:** GPT_5_MINI, GPT_4_1_MINI ou GPT_4_O_MINI nao acionam intencoes de forma confiavel. Modelos mini nao conseguem preencher campos JSON corretamente.
**Solucao:** Use no minimo GPT_5 para intencoes. Para fluxos SPIN ou multi-step, use CLAUDE_4_5_SONNET.

---

## Erros de Canal/WhatsApp

### 15. Confundir API Oficial com Nao-Oficial
**Erro:** Esperar usar WhatsApp no celular com API oficial (CLOUD_API).
**Esclarecimento:**
- CLOUD_API (oficial Meta): Gratuita, mas WhatsApp SAI do celular. Precisa Business Manager.
- Z_API (nao oficial): R$97/mes extra, mas celular continua funcionando normalmente.

### 16. Nao configurar tempo de resposta do bot
**Erro:** Bot responde instantaneamente, parecendo robotico.
**Solucao:** O agrupamento de mensagens (messageGroupingTime) ja ajuda. Alguns usuarios configuram delay via webhook.

---

## Erros de Transferencia/Inatividade

### 17. Nao marcar "returnOnFinish" na transferencia
**Erro:** `returnOnFinish: false`. Apos humano assumir, agente NUNCA retoma.
**Solucao:** Sempre `returnOnFinish: true` para que IA volte a responder.

### 18. Follow-up sem horario definido (loop de creditos)
**Erro:** `allowAllHours: true` sem `finishOn`. Agente envia follow-up de madrugada infinitamente.
**Solucao:** Defina `workingHours` E `finishOn` com tempo maximo.

### 19. Nao definir finishOn nas acoes de inatividade
**Erro:** Sem `finishOn`, o atendimento nunca encerra automaticamente.
**Solucao:** Sempre defina `finishOn: {"seconds": 3600}` (ou valor adequado).

---

## Erros Gerais

### 20. Publicar token/chave API em grupos
**Erro:** Compartilhar Bearer token em grupos de suporte.
**Solucao:** NUNCA compartilhe tokens. Se exposto, gere um novo imediatamente.

---

## Checklist de Diagnostico Rapido

Quando o agente nao funciona como esperado:

1. [ ] O modelo e adequado para a complexidade da tarefa?
2. [ ] `messageGroupingTime` esta configurado (nao NO_GROUP)?
3. [ ] `limitSubjects` esta ativo?
4. [ ] Treinamentos usam afirmacoes diretas (nao condicionais)?
5. [ ] Cada produto/servico tem seu proprio treinamento?
6. [ ] O comportamento tem menos de 3000 caracteres?
7. [ ] O comportamento inclui "NUNCA invente informacoes"?
8. [ ] Intencoes tem `details` bem descritos?
9. [ ] `returnOnFinish` esta true nas transferencias?
10. [ ] `finishOn` esta definido nas acoes de inatividade?
10b. [ ] PUT de intencao incluiu o array `fields` completo?
11. [ ] Timezone esta correto nas settings?
12. [ ] O agente esta ATIVO (nao inativo)?
13. [ ] O token esta valido (nao expirado)?
14. [ ] Tem creditos disponiveis no workspace?
