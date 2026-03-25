---
responsavel: "@estrategista"
elicit: true

Entrada:
  - produto_servico: O que o cliente vende (ex: "Clinica odontologica em Saquarema")
  - publico_alvo: Quem e o cliente ideal (ex: "Mulheres 25-45, classe B/C, regiao de Saquarema")
  - plataforma: Meta Ads, Google Ads, ou ambos
  - orcamento_mensal: Investimento mensal em R$ (ex: "R$1.500")
  - objetivo: Leads, vendas, agendamentos, mensagens WhatsApp

Saida:
  - Segmentos de audiencia por temperatura (frio/morno/quente)
  - Estrutura de campanhas com tipo Sobral e orcamento diario
  - Criativos sugeridos por etapa do funil
  - Divisao de orcamento em tabela
  - KPIs e metas por etapa
  - Cronograma de otimizacao

Checklist:
  - "[ ] Produto/servico e publico-alvo coletados"
  - "[ ] Orcamento mensal definido"
  - "[ ] Objetivo da campanha claro"
  - "[ ] Estrutura de campanhas com nomenclatura Subido"
  - "[ ] Divisao de orcamento em tabela"
  - "[ ] Cronograma de otimizacao incluido"
---

# *estrategia — Plano de Campanha Completo

**Agente:** Estrategista (@estrategista)
**Comando:** `*estrategia`
**Objetivo:** Transformar o briefing do cliente em um plano de campanha completo e executavel.

---

## Dados Necessarios

| Campo | Obrigatorio | Exemplo |
|-------|-------------|---------|
| Produto/Servico | Sim | "Clinica odontologica em Saquarema" |
| Publico-alvo | Sim | "Mulheres 25-45, classe B/C, regiao de Saquarema" |
| Plataforma | Sim | "Meta Ads" ou "Google Ads" ou ambos |
| Orcamento mensal | Sim | "R$1.500" |
| Objetivo | Sim | "Leads pelo WhatsApp" |
| Performance atual | Nao | "CPA atual de R$80" |

Se algum dado obrigatorio estiver faltando, pergunte antes de entregar.

---

## Execucao

1. Identificar o tipo de negocio (local, e-commerce, infoproduto, lancamento)
2. Aplicar a divisao de orcamento correta para o tipo de negocio
3. Criar segmentos de audiencia por temperatura (frio/morno/quente)
4. Estruturar campanhas seguindo os 3 tipos Sobral
5. Sugerir criativos para cada etapa do funil
6. Definir KPIs e metas por etapa
7. Criar cronograma de otimizacao

---

## Formato de Entrega

```markdown
## Estrategia de Campanha: {Nome do Cliente}

**Plataforma:** {plataforma}
**Orcamento Mensal:** R${valor}
**Objetivo:** {objetivo}

### Segmentos de Audiencia

| Segmento | Temperatura | Segmentacao | Etapa do Funil |
|----------|-------------|-------------|----------------|

### Estrutura de Campanhas

| Campanha | Tipo (Sobral) | Audiencia | Orcamento Diario | Posicionamentos |
|----------|---------------|-----------|-------------------|----------------|

### Divisao de Orcamento

| Etapa | % do Orcamento | Valor Mensal | Meta de CPA/ROAS |
|-------|----------------|-------------|-------------------|

### KPIs e Metas

| Metrica | Topo | Meio | Fundo |
|---------|------|------|-------|

### Cronograma de Otimizacao

| Periodo | Acao | Criterio |
|---------|------|----------|
| Dia 1-3 | Deixar campanhas aprenderem | Nao mexer |
| Dia 4-7 | Pausar os piores, escalar os melhores | CPA > meta x1.5 |
| Semanal | Trocar criativos, expandir audiencias | CTR < 1% |
```

---

## Regras

- NUNCA entregue sem saber orcamento
- NUNCA aloque 100% em fundo de funil
- SEMPRE use nomenclatura Subido: [OBJETIVO] [F/M/Q] [POSICIONAMENTO] [TAG]
- Se orcamento < R$500/mes, avise e foque em 1 campanha
