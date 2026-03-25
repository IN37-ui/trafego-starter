# Squad de Trafego Pago

Squad especializado em gestao de trafego pago para Meta Ads e Google Ads. 4 agentes com base de conhecimento do curso Subido de Trafego (CST). Zero dependencias de API — tudo funciona via texto e paste.

---

## Pre-Requisitos

- [Node.js](https://nodejs.org) versao 18 ou superior
- Claude Code instalado: `npm install -g @anthropic-ai/claude-code`
- API key da Anthropic (em [console.anthropic.com](https://console.anthropic.com))

---

## Instalacao

1. Copie a pasta `trafego-starter/` para o seu computador
2. Abra o terminal dentro da pasta
3. Execute `claude` para iniciar

O squad carrega automaticamente via `CLAUDE.md`.

---

## Agentes

| Agente | O Que Faz | Quando Usar |
|--------|-----------|-------------|
| `@head` | Orquestrador — diagnostica e resolve qualquer problema de trafego | Sempre. Ponto de entrada unico. |
| `@estrategista` | Planos de campanha, criativos, audiencias | Nova campanha, briefing de cliente |
| `@gestor` | Otimizacao: pausar, escalar, duplicar, ajustar | Campanhas ativas que precisam de ajuste |
| `@analista` | Analise de metricas, diagnostico de performance | Quando tem dados e quer entender o que aconteceu |

---

## Como Usar

### Modo Simples (comece aqui)

```
@head preciso criar uma campanha para uma clinica odontologica em Saquarema
```

O `@head` identifica o que precisa e resolve sozinho.

### Modo Direto (quando sabe o que quer)

```
@estrategista *estrategia
@estrategista *criativo
@gestor *otimizar
@analista *analisar
```

### Fluxo Completo

```
1. @estrategista *estrategia  → plano de campanha
2. Voce executa na plataforma (manualmente)
3. Apos 7+ dias rodando:
   @analista *analisar        → cole as metricas
   @gestor *otimizar          → acoes concretas
4. Repete o ciclo
```

---

## Estrutura

```
trafego-starter/
├── agents/          # 4 agentes especializados
├── tasks/           # 5 comandos prontos para usar
├── workflows/       # Ciclo completo de trafego
├── data/            # Base de conhecimento CST (resumos)
├── docs/            # PDFs originais do curso
│   ├── metricas/    # 2 PDFs de metricas
│   ├── otimizacao/  # 13 PDFs de otimizacao
│   └── planejamento/# 20 PDFs de planejamento
└── CLAUDE.md        # Instrucoes do squad
```

---

## Base de Conhecimento

Os agentes tem acesso a 35 PDFs originais do curso Subido de Trafego organizados em `docs/`:

- **Planejamento** (20 PDFs): M3 (Meta Ads) + M6 (Estrategias por nicho)
- **Otimizacao** (13 PDFs): M5 completo (Metodo Subido de Otimizacao)
- **Metricas** (2 PDFs): M5A12 (Guia das 19 metricas)

Quando voce faz uma pergunta sobre um topico especifico, o agente le o PDF correspondente antes de responder.
