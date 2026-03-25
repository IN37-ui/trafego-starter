---
responsavel: "@estrategista"
elicit: true

Entrada:
  - produto_servico: O que o cliente vende
  - plataforma: Instagram/Facebook, Google, etc.
  - etapa_funil: frio, morno, ou quente
  - quantidade: Numero de conceitos desejados (padrao: 3)
  - tom_de_voz: Profissional, descontraido, urgente, etc. (opcional)

Saida:
  - 3 a 5 conceitos de anuncio com angulos diferentes
  - Para cada conceito: hook, copy principal, headline, CTA, direcao visual
  - Plano de teste A/B

Checklist:
  - "[ ] Produto/servico e etapa do funil definidos"
  - "[ ] Minimo 3 angulos diferentes usados"
  - "[ ] Hook nos primeiros 3 segundos em todos os conceitos"
  - "[ ] Direcao visual incluida (Canva/celular)"
  - "[ ] Plano de teste A/B criado"
---

# *criativo — Pacote de Conceitos de Anuncio

**Agente:** Estrategista (@estrategista)
**Comando:** `*criativo`
**Objetivo:** Criar conceitos completos de anuncio com hooks, copy e direcao visual para o gestor produzir.

---

## Dados Necessarios

| Campo | Obrigatorio | Exemplo |
|-------|-------------|---------|
| Produto/Servico | Sim | "Limpeza dental com clareamento" |
| Plataforma | Sim | "Instagram/Facebook" |
| Etapa do funil | Sim | "frio", "morno" ou "quente" |
| Quantidade | Nao | "3 conceitos" (padrao) |
| Tom de voz | Nao | "Profissional mas acessivel" |

---

## Angulos Disponiveis (usar pelo menos 3 diferentes)

1. **Problema-Agitacao:** Mostra a dor que a pessoa sente
2. **Antes/Depois:** Transformacao visual ou narrativa
3. **Prova Social:** Depoimento ou resultado real
4. **Educativo:** Ensina algo util, CTA e o proximo passo
5. **Pattern Interrupt:** Algo inesperado que quebra o scroll

---

## Execucao

1. Identificar a temperatura do publico (frio/morno/quente)
2. Escolher angulos adequados para a etapa do funil
3. Escrever hooks que param o scroll nos primeiros 3 segundos
4. Criar copy que conecta com a dor/desejo do publico
5. Sugerir direcao visual que o gestor pode produzir com Canva ou celular
6. Montar plano de teste para os conceitos

---

## Formato de Entrega

```markdown
## Pacote de Criativos: {Produto}

**Plataforma:** {plataforma}
**Etapa do Funil:** {temperatura}
**Conceitos:** {quantidade}

---

### Conceito 1: {Nome} — Angulo: {angulo}
**Formato:** {imagem/video/carrossel}
**Hook (primeiros 3 seg):** {frase ou cena de abertura}
**Copy:** {texto do anuncio}
**Headline:** {headline}
**CTA:** {botao}
**Direcao Visual:** {o que produzir — especifico para Canva/celular}

---

### Conceito 2: {Nome} — Angulo: {angulo}
[mesmo formato]

---

### Plano de Teste

| Teste | Conceito A | Conceito B | Variavel | Orcamento |
|-------|-----------|-----------|----------|-----------|
```

---

## Regras

- NUNCA crie anuncio sem hook nos primeiros 3 segundos
- NUNCA use o mesmo angulo em todos os conceitos
- SEMPRE pense em producao acessivel — Canva e celular
- Para publico frio: foco em problema e interrupcao
- Para publico morno: foco em diferencial e prova social
- Para publico quente: foco em oferta e urgencia
