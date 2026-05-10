# Squad de Trafego Pago — Instalador (Windows PowerShell)
# Uso: .\install.ps1 [diretorio-destino]
# Se der erro de execution policy:
#   powershell -ExecutionPolicy Bypass -File .\install.ps1

$ErrorActionPreference = "Stop"

$Repo = "IN37-ui/squad-trafego-pago"
$TargetDir = if ($args[0]) { $args[0] } else { "squad-trafego-pago" }

Write-Host ""
Write-Host "============================================="
Write-Host " Squad de Trafego Pago — Instalador"
Write-Host "============================================="
Write-Host ""

# --- 1. Pre-checagens ----------------------------
function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

if (-not (Test-Command "git")) {
    Write-Host "[ERR] git nao encontrado."
    Write-Host "      Instale em: https://git-scm.com"
    exit 1
}

$UseGh = $true
if (-not (Test-Command "gh")) {
    Write-Host "[!] GitHub CLI (gh) nao encontrado."
    Write-Host "    Recomendado instalar em: https://cli.github.com"
    Write-Host "    Ou via winget: winget install GitHub.cli"
    $ans = Read-Host "    Continuar com HTTPS basico? (vai pedir login) [s/N]"
    if ($ans -notmatch "^(s|S|sim|SIM)$") { exit 1 }
    $UseGh = $false
}

if (-not (Test-Command "claude")) {
    Write-Host "[!] Claude Code nao encontrado. Apos a instalacao, rode:"
    Write-Host "    npm install -g @anthropic-ai/claude-code"
    Write-Host ""
}

# --- 2. Autenticacao -----------------------------
if ($UseGh) {
    & gh auth status 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[..] Autenticando no GitHub via gh CLI..."
        & gh auth login
    } else {
        $user = & gh api user --jq .login
        Write-Host "[OK] gh CLI ja autenticado: $user"
    }
}

# --- 3. Destino ----------------------------------
if (Test-Path $TargetDir) {
    Write-Host "[ERR] Diretorio '$TargetDir' ja existe. Remova ou use outro nome."
    exit 1
}

# --- 4. Clone ------------------------------------
Write-Host "[..] Clonando $Repo -> $TargetDir"
if ($UseGh) {
    & gh repo clone $Repo $TargetDir
} else {
    & git clone "https://github.com/$Repo.git" $TargetDir
}

if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERR] Clone falhou. Verifique seu acesso ao repo (privado)."
    exit 1
}

# --- 5. Pos-instalacao ---------------------------
Set-Location $TargetDir
Write-Host ""
Write-Host "[OK] Squad instalado em: $(Get-Location)"
Write-Host ""
Write-Host "Proximos passos:"
Write-Host "  cd $TargetDir"
Write-Host "  claude"
Write-Host ""
Write-Host "Para atualizar futuramente: git pull"
Write-Host ""