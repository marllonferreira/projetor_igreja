# ==============================================================================
# PROJETOR IGREJA - Script de Empacotamento para Distribuição (Release)
# ==============================================================================

# Garante execução no diretório do script
Set-Location -Path $PSScriptRoot

# Ajusta codificação do console para UTF-8
try {
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
} catch {}

# Personaliza o título da janela
try {
    $Host.UI.RawUI.WindowTitle = "Projetor Igreja - Gerador de Build (Release)"
} catch {}

# Limpa a tela
Clear-Host
try {
    [Console]::CursorLeft = 0
} catch {}

Write-Host ""
Write-Host "=================================================================" -ForegroundColor Magenta
Write-Host "   PROJETOR IGREJA - GERADOR DE PACOTE DE DISTRIBUIÇÃO (BUILD)   " -ForegroundColor White
Write-Host "=================================================================" -ForegroundColor Magenta
Write-Host ""

# -- ETAPA 1: Identificação da Versão --
Write-Host "[1/5] Lendo informações do manifesto..." -ForegroundColor Cyan

if (-not (Test-Path 'manifest.json')) {
    Write-Host ""
    Write-Host "[ERRO CRÍTICO] Arquivo 'manifest.json' não encontrado na raiz do projeto!" -ForegroundColor Red
    exit 1
}

$manifest = Get-Content 'manifest.json' -Raw | ConvertFrom-Json
$versao = $manifest.version
Write-Host "  -> [OK] Versão oficial identificada: v$versao" -ForegroundColor Green
Write-Host ""

# -- ETAPA 2: Limpeza de Versões Antigas --
$zipName = "projetor_igreja_v$versao.zip"
Write-Host "[2/5] Verificando se existe pacote anterior da mesma versão..." -ForegroundColor Cyan

if (Test-Path $zipName) {
    $tamanhoAntigo = [math]::Round(((Get-Item $zipName).Length / 1KB), 1)
    Write-Host "  -> [i]  Pacote anterior encontrado: $zipName ($tamanhoAntigo KB)" -ForegroundColor DarkYellow
    Remove-Item -Force $zipName -ErrorAction SilentlyContinue
    Write-Host "  -> [OK] Arquivo anterior '$zipName' excluído para nova geração." -ForegroundColor Yellow
} else {
    Write-Host "  -> [OK] Nenhum pacote anterior de v$versao encontrado. Criando pacote do zero." -ForegroundColor DarkGray
}
Write-Host ""

# -- ETAPA 3: Seleção e Validação dos Arquivos --
Write-Host "[3/5] Selecionando e validando os arquivos que entrarão no pacote..." -ForegroundColor Cyan

$itens = @(
    'manifest.json',
    'background.js',
    'content.js',
    'popup.html',
    'popup.js',
    'projetor.html',
    'projetor.js',
    'projetor_biblia.html',
    'projetor_biblia.js',
    'projetor_midia.html',
    'projetor_midia.js',
    'projetor_time.html',
    'projetor_time.js',
    'assets',
    'LICENSE',
    'Como Instalar.txt'
)

$itensValidados = @()
$itensFaltando = 0

foreach ($item in $itens) {
    if (Test-Path $item) {
        Write-Host "  + Adicionando: $item" -ForegroundColor Gray
        $itensValidados += $item
    } else {
        Write-Host "  ! Alerta: Item ausente ($item)" -ForegroundColor Yellow
        $itensFaltando++
    }
}

Write-Host ""
if ($itensFaltando -eq 0) {
    $totalItens = $itensValidados.Count
    Write-Host "  -> [OK] Total de $totalItens itens verificados e prontos para compressão." -ForegroundColor Green
}
Write-Host ""
Write-Host "  [i] Arquivos/pastas protegidos (ignorados do pacote):" -ForegroundColor DarkCyan
$itensIgnorados = @(
    'README.md',
    'release_notes.md',
    'PRIVACY.md',
    'doc/',
    'Planejamento Futuro/',
    'AGENTS.md',
    '.agents/',
    '.git/'
)
foreach ($ignorado in $itensIgnorados) {
    Write-Host "      - $ignorado" -ForegroundColor DarkGray
}
Write-Host ""

# -- ETAPA 4: Compactação ZIP --
Write-Host "[4/5] Comprimindo arquivos e gerando o pacote ZIP final..." -ForegroundColor Cyan
Compress-Archive -Path $itensValidados -DestinationPath $zipName -Force
Write-Host "  -> [OK] Pacote versionado '$zipName' gerado com sucesso!" -ForegroundColor Green
Write-Host ""

# -- ETAPA 5: Resumo e Conclusão --
Write-Host "[5/5] Conferindo resultado final..." -ForegroundColor Cyan

if (Test-Path $zipName) {
    $itemZip = Get-Item $zipName
    $tamanhoKb = [math]::Round(($itemZip.Length / 1KB), 1)
    $tamanhoMb = [math]::Round(($itemZip.Length / 1MB), 2)
    $caminhoCompleto = $itemZip.FullName

    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Green
    Write-Host "   PACOTE GERADO COM SUCESSO!                                    " -ForegroundColor White
    Write-Host "=================================================================" -ForegroundColor Green
    Write-Host "   Nome do Arquivo:   $zipName" -ForegroundColor White
    Write-Host "   Versão Empacotada: v$versao" -ForegroundColor Cyan
    Write-Host "   Tamanho Final:     $tamanhoKb KB (~$tamanhoMb MB)" -ForegroundColor Yellow
    Write-Host "   Local do Pacote:   $caminhoCompleto" -ForegroundColor DarkGray
    Write-Host "=================================================================" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "[ERRO] Não foi possível confirmar a criação de '$zipName'." -ForegroundColor Red
}

if (-not [Console]::IsInputRedirected) {
    Write-Host "Pressione qualquer tecla para encerrar..." -ForegroundColor Gray
    try {
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    } catch { }
}
