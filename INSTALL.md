# Como Instalar o Squad de Trafego Pago

Guia rapido para quem foi convidado pra acessar este repo privado.

---

## Pre-requisitos

1. **Conta no GitHub** ([criar gratis](https://github.com/signup)) com seu nome de usuario informado ao Igor
2. **Node.js 18+** ([baixar](https://nodejs.org))
3. **Git** ([baixar](https://git-scm.com))
4. **Claude Code** instalado:
   ```bash
   npm install -g @anthropic-ai/claude-code
   ```

> **Opcional mas recomendado:** [GitHub CLI](https://cli.github.com) (`gh`) — facilita a autenticacao.

---

## 1. Aceitar o convite

Voce vai receber um email do GitHub com o titulo:
> *"[GitHub] @IN37-ui invited you to collaborate on IN37-ui/squad-trafego-pago"*

Clique em **View invitation** e aceite. Sem isso voce nao consegue clonar.

Tambem da pra aceitar direto: https://github.com/IN37-ui/squad-trafego-pago/invitations

---

## 2. Rodar o instalador

### Linux / Mac / WSL (Windows)

```bash
curl -O https://raw.githubusercontent.com/IN37-ui/squad-trafego-pago/master/install.sh
bash install.sh
```

### Windows PowerShell

```powershell
iwr -Uri "https://raw.githubusercontent.com/IN37-ui/squad-trafego-pago/master/install.ps1" -OutFile install.ps1
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

> Como o repo e privado, os scripts acima so funcionam se voce baixar o arquivo apos clonar manualmente uma vez. Veja a opcao abaixo se for sua primeira instalacao.

---

## 2b. Instalacao manual (primeira vez, repo privado)

### Opcao A — GitHub CLI (mais facil)

```bash
gh auth login                                       # autentica uma vez
gh repo clone IN37-ui/squad-trafego-pago
cd squad-trafego-pago
claude
```

### Opcao B — Git puro com Personal Access Token

1. Crie um token em https://github.com/settings/tokens/new
   - Escopo: `repo` (read)
   - Expiration: 90 dias (ou customizado)
2. Clone usando o token:
   ```bash
   git clone https://<SEU_USUARIO>:<SEU_TOKEN>@github.com/IN37-ui/squad-trafego-pago.git
   cd squad-trafego-pago
   claude
   ```

---

## 3. Usar o squad

Dentro da pasta, abra o Claude Code:

```bash
claude
```

O `CLAUDE.md` carrega o squad automaticamente. Comece com:

```
@head preciso de um plano de campanha para [seu cenario]
```

Veja o [README.md](README.md) para a lista completa de agentes e comandos.

---

## Atualizar

Sempre que o Igor publicar mudancas:

```bash
cd squad-trafego-pago
git pull
```

---

## Problemas comuns

| Erro | Solucao |
|------|---------|
| `Permission denied` ao clonar | Voce nao aceitou o convite ainda. Veja passo 1 |
| `gh: command not found` | Instale o GitHub CLI ou use a Opcao B com token |
| `claude: command not found` | Rode `npm install -g @anthropic-ai/claude-code` |
| Script `install.ps1` bloqueado | Use `powershell -ExecutionPolicy Bypass -File .\install.ps1` |
| `repository not found` | Repo e privado — confirme com o Igor que voce foi convidado |