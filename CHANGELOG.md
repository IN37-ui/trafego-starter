# Changelog

## [1.1.0] — 2026-05-10

### Adicionado
- 5 skills/personas extras em `skills/`:
  - `criativo` (tier 2): Arquiteto de anuncios — hooks, copy e formatos
  - `escalador` (tier 2): Escala vertical/horizontal de campanhas
  - `pixel` (tier 2): Configuracao e debug de Pixel/CAPI
  - `pedro-sobral` (tier 1): Persona consultiva do Ninja Supremo do Trafego
  - `squad` (orquestrador): Carrega o squad inteiro como skill unica

### Alterado
- Repositorio renomeado: `trafego-starter` -> `squad-trafego-pago`
- Repositorio agora privado (contem material protegido por direitos autorais)
- Estrutura atualizada: agora 9 personas totais (4 agentes + 5 skills)

## [1.0.0] — 2026-03-25

### Adicionado
- 4 agentes especializados:
  - `head` (tier 0): Orquestrador — ponto de entrada unico do squad
  - `estrategista` (tier 1): Planos de campanha e criativos
  - `gestor` (tier 1): Otimizacao e execucao de campanhas
  - `analista` (tier 1): Analise de metricas e diagnosticos
- 5 tasks com frontmatter descritivo:
  - `*estrategia`: Plano de campanha completo
  - `*criativo`: Pacote de conceitos de anuncio
  - `*otimizar`: Otimizacao de campanhas ativas
  - `*analisar`: Analise de performance por metricas coladas
  - `*diagnosticar`: Diagnostico de qualquer problema de trafego
- Workflow `wf-ciclo-trafego`: Ciclo completo Estrategia -> Criativos -> Analise -> Otimizacao
- Base de conhecimento CST:
  - 35 PDFs originais em `docs/` (planejamento, otimizacao, metricas)
  - 3 arquivos de dados em `data/` (M3, M5, M6 — resumos estruturados)
- Estrutura reorganizada: `agents/`, `tasks/`, `workflows/`
- `README.md` com guia de instalacao e uso
- `squad.yaml` com `entry_agent`, `slashPrefix` e estrutura completa
