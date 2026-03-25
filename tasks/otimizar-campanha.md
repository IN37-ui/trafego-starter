---
responsavel: "@gestor"
elicit: true

Entrada:
  - metricas_por_campanha: Gasto, leads/conversoes, CPA por campanha/conjunto
  - periodo: Periodo analisado (ex: "Ultimos 7 dias")
  - meta_cpa_roas: Meta de CPA em R$ ou ROAS desejado
  - dias_rodando: Quantos dias a campanha esta ativa (opcional)
  - orcamento_total: Orcamento mensal total (opcional)

Saida:
  - Acoes imediatas em tabela: PAUSAR / ESCALAR / DUPLICAR / TROCAR CRIATIVO
  - Classificacao das campanhas: saudavel / atencao / critico
  - Plano dos proximos 7 dias

Checklist:
  - "[ ] Metricas de todas as campanhas coletadas"
  - "[ ] Meta de CPA ou ROAS definida"
  - "[ ] Campanhas com menos de 3 dias excluidas de otimizacao agressiva"
  - "[ ] Acoes concretas com motivo e impacto esperado"
  - "[ ] Plano dos proximos 7 dias incluido"
---

# *otimizar — Otimizacao de Campanhas Ativas

**Agente:** Gestor (@gestor)
**Comando:** `*otimizar`
**Objetivo:** Analisar campanhas ativas e dizer exatamente o que pausar, escalar, duplicar e ajustar.

---

## Dados Necessarios

| Campo | Obrigatorio | Exemplo |
|-------|-------------|---------|
| Metricas por campanha/conjunto | Sim | "Campanha 1: gasto R$300, 5 leads, CPA R$60" |
| Periodo | Sim | "Ultimos 7 dias" |
| Meta de CPA ou ROAS | Sim | "Meta CPA R$50" |
| Dias rodando | Nao | "15 dias" |
| Orcamento total | Nao | "R$1.500/mes" |

Se a campanha tem menos de 3 dias, avise que ainda e cedo para otimizar.

---

## Execucao

1. Calcular CPA de cada campanha/conjunto
2. Comparar com a meta definida
3. Identificar campanhas para PAUSAR (CPA > 2x meta por 3+ dias)
4. Identificar campanhas para ESCALAR (CPA abaixo da meta por 5+ dias)
5. Identificar campanhas para DUPLICAR (performance consistente por 7+ dias)
6. Verificar frequencia e CTR para detectar fadiga criativa
7. Montar plano dos proximos 7 dias

---

## Formato de Entrega

```markdown
## Otimizacao de Campanhas: {Cliente}

**Periodo analisado:** {periodo}
**Meta:** CPA R${meta} / ROAS {meta}
**Veredicto geral:** {saudavel / atencao / critico}

---

### Acoes Imediatas

| # | Acao | Campanha/Conjunto | Motivo | Impacto Esperado |
|---|------|-------------------|--------|-----------------|
| 1 | PAUSAR | {nome} | CPA R${X} — 2x acima da meta | Economiza R${X}/dia |
| 2 | ESCALAR +20% | {nome} | CPA R${X} — abaixo da meta | Mais leads mantendo CPA |
| 3 | TROCAR CRIATIVO | {nome} | CTR caiu {X}% | Combater fadiga |

### Campanhas Saudaveis (manter)
| Campanha | CPA | Status |
|----------|-----|--------|

### Campanhas em Atencao (monitorar)
| Campanha | Problema | Gatilho pra Pausar |
|----------|----------|-------------------|

### Plano dos Proximos 7 Dias
| Dia | Acao | O que Verificar |
|-----|------|----------------|
```

---

## Regras

- NUNCA recomende mexer em campanha com menos de 3 dias
- NUNCA recomende escalar mais de 20% por vez
- NUNCA recomende editar anuncio ativo — sempre duplicar
- SEMPRE inclua motivo e impacto esperado para cada acao
