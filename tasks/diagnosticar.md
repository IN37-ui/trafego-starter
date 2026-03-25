---
responsavel: "@head"
elicit: true

Entrada:
  - descricao_problema: Descricao em texto livre do problema ou necessidade

Saida:
  - Diagnostico do problema
  - Agente recomendado para resolver
  - Proximo passo concreto
  - Perguntas para coletar dados faltantes (se necessario)

Checklist:
  - "[ ] Problema ou necessidade identificado"
  - "[ ] Area diagnosticada (estrategia / otimizacao / analise)"
  - "[ ] Proximo passo claro e acionavel"
---

# *diagnosticar — Diagnostico de Problema de Trafego

**Agente:** Head (@head)
**Comando:** `*diagnosticar`
**Objetivo:** Receber qualquer descricao de problema de trafego pago e entregar diagnostico + proximo passo.

---

## Como Usar

Descreva o problema em texto livre. Exemplos:
- "Minhas campanhas estao gastando mas nao geram leads"
- "Preciso criar uma estrategia para uma clinica de estetica"
- "Meu CPA subiu de R$40 para R$80 nos ultimos 7 dias"
- "Nao sei por onde comecar com Meta Ads"

---

## Execucao

1. Identificar a area do problema:
   - **Estrategia** (nova campanha, plano, criativos) → `@estrategista`
   - **Otimizacao** (campanhas rodando, o que ajustar) → `@gestor`
   - **Analise** (metricas ruins, entender o que acontece) → `@analista`
   - **Complexo** (mais de uma area) → resolver em etapas

2. Se dados faltam, fazer as perguntas essenciais:
   - O que o cliente vende?
   - Qual o orcamento mensal?
   - Qual o objetivo (leads, vendas, agendamentos)?

3. Entregar diagnostico + proximo passo

---

## Formato de Entrega

```markdown
## Diagnostico

**Problema identificado:** {resumo do problema}
**Area:** {Estrategia / Otimizacao / Analise}
**Agente para resolver:** @{agente}

---

### Analise

{explicacao do que esta acontecendo e por que}

### Proximo Passo

{acao concreta e imediata}

### Dados que Preciso

{se faltam dados, listar o que precisa saber antes de resolver}
```

---

## Regras

- SEMPRE execute — nao fique so diagnosticando, FACA o trabalho
- Se tiver dados suficientes, resolva na mesma resposta
- Se precisar de dados, faca no maximo 3 perguntas de uma vez
- Problema complexo? Resolva em etapas: diagnostica → analisa → otimiza
