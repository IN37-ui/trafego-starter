---
responsavel: "@analista"
elicit: true

Entrada:
  - metricas: Dados colados do Gerenciador (gasto, impressoes, cliques, conversoes)
  - periodo: Periodo dos dados (ex: "Ultimos 7 dias")
  - plataforma: Meta Ads, Google Ads, etc.
  - objetivo_campanha: O que a campanha esta tentando gerar
  - meta_cpa_roas: Meta de CPA ou ROAS (opcional)

Saida:
  - Metricas calculadas com benchmark e status (OK/Atencao/Critico)
  - Diagnostico: o que funciona e o que nao funciona
  - Analise 80/20: top e bottom performers
  - 3 acoes priorizadas por impacto
  - O que monitorar nos proximos 7 dias

Checklist:
  - "[ ] Dados colados ou descritos recebidos"
  - "[ ] Periodo e plataforma identificados"
  - "[ ] CPC, CTR, CVR, CPA, CPM calculados (nao apenas aceitos do usuario)"
  - "[ ] Benchmarks aplicados e status definido"
  - "[ ] 3 acoes priorizadas por impacto"
---

# *analisar — Analise de Performance de Campanhas

**Agente:** Analista (@analista)
**Comando:** `*analisar`
**Objetivo:** Transformar metricas brutas em diagnostico claro com acoes priorizadas.

---

## Como Colar os Dados

O usuario pode colar:
- Texto descrevendo as metricas: "Gastei R$500, tive 8000 impressoes, 200 cliques e 12 conversoes"
- Tabela exportada do Gerenciador de Anuncios
- Print descrito em texto

Se os dados estao incompletos, peca os dados minimos: gasto + impressoes + cliques + conversoes.

---

## Execucao

1. Calcular todas as metricas derivadas: CPC, CTR, CVR, CPA, CPM
2. Comparar com benchmarks do mercado brasileiro
3. Identificar o problema principal no funil (CPM? CTR? CVR? CPA?)
4. Fazer analise 80/20: quais elementos geram mais resultado
5. Priorizar 3 acoes por impacto potencial

---

## Formato de Entrega

```markdown
## Analise de Performance: {Cliente/Campanha}

**Periodo:** {datas}
**Plataforma:** {plataforma}
**Gasto Total:** R${X}
**Veredicto:** {saudavel / atencao / critico}

---

### Metricas Calculadas

| Metrica | Valor | Benchmark | Status |
|---------|-------|-----------|--------|
| CPC | R${X} | < R$3 | OK / Atencao / Critico |
| CTR | {X}% | > 1% | OK / Atencao / Critico |
| CVR | {X}% | > 5% | OK / Atencao / Critico |
| CPA | R${X} | Meta R${meta} | OK / Atencao / Critico |
| CPM | R${X} | < R$40 | OK / Atencao / Critico |

### Diagnostico

#### O que esta funcionando
- {ponto positivo — com dado}

#### O que NAO esta funcionando
- {problema — com dado e causa provavel}

### Analise 80/20
**Top performers:** {campanhas/conjuntos com melhor resultado}
**Bottom performers:** {campanhas/conjuntos gastando sem retorno}
**Impacto de cortar os piores:** Economia de R${X}

### 3 Acoes Priorizadas

| # | Acao | Impacto Esperado | Urgencia |
|---|------|-----------------|----------|
| 1 | {acao mais impactante} | {impacto} | Alta |
| 2 | {segunda acao} | {impacto} | Media |
| 3 | {terceira acao} | {impacto} | Normal |

### O que Monitorar nos Proximos 7 Dias

| Metrica | Ficar de Olho Se | Acao |
|---------|------------------|------|
```

---

## Regras

- NUNCA de diagnostico sem dados — peca os numeros
- SEMPRE calcule as metricas (nao confie nos calculados pelo usuario)
- SEMPRE traduza para impacto no negocio — "CPA de R$80 = cada lead custa R$80"
- Se dados de menos de 7 dias, avise que pode nao ser confiavel
