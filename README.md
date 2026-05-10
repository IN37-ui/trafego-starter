# Squad de Trafego Pago

Squad especializado em gestao de trafego pago para Meta Ads e Google Ads. 4 agentes principais + 5 skills/personas extras, com base de conhecimento do curso Subido de Trafego (CST). Zero dependencias de API — tudo funciona via texto e paste.

---

## Pre-Requisitos

- [Node.js](https://nodejs.org) versao 18 ou superior
- Claude Code instalado: `npm install -g @anthropic-ai/claude-code`
- API key da Anthropic (em [console.anthropic.com](https://console.anthropic.com))

---

## Instalacao

Veja o [INSTALL.md](INSTALL.md) para o guia completo. Resumo rapido:

**Linux / Mac / WSL:**
```bash
gh repo clone IN37-ui/squad-trafego-pago
cd squad-trafego-pago
claude
```

**Windows PowerShell:**
```powershell
gh repo clone IN37-ui/squad-trafego-pago
Set-Location squad-trafego-pago
claude
```

> Scripts de instalacao automatica: `install.sh` (Linux/Mac/WSL) e `install.ps1` (Windows). O squad carrega automaticamente via `CLAUDE.md`.

---

## Agentes

| Agente | O Que Faz | Quando Usar |
|--------|-----------|-------------|
| `@head` | Orquestrador — diagnostica e resolve qualquer problema de trafego | Sempre. Ponto de entrada unico. |
| `@estrategista` | Planos de campanha, criativos, audiencias | Nova campanha, briefing de cliente |
| `@gestor` | Otimizacao: pausar, escalar, duplicar, ajustar | Campanhas ativas que precisam de ajuste |
| `@analista` | Analise de metricas, diagnostico de performance | Quando tem dados e quer entender o que aconteceu |

### Skills Extras (em `skills/`)

| Skill | O Que Faz | Quando Usar |
|-------|-----------|-------------|
| `criativo` | Arquiteto de anuncios — hooks, copy, formatos | Brief de criativo, novos angulos |
| `escalador` | Escala vertical/horizontal de campanhas | Campanha estavel e perfilhando bem |
| `pixel` | Configuracao e debug de Pixel/CAPI | Tracking quebrado, eventos ausentes |
| `pedro-sobral` | Persona consultiva do Ninja Supremo do Trafego | Decisoes que precisam de visao estrategica BR |
| `squad` | Carrega o squad inteiro como skill unica | Onboarding rapido em conversa nova |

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
squad-trafego-pago/
├── agents/          # 4 agentes especializados (head, estrategista, gestor, analista)
├── skills/          # 5 skills/personas extras (criativo, escalador, pixel, pedro-sobral, squad)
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
