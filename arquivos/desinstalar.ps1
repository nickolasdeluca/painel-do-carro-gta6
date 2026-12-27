# Remove o Painel do Carro. O VISE continua instalado.
param([string]$Vodka = '')
$ErrorActionPreference = 'Stop'
$Pkg = Split-Path -Parent $PSScriptRoot
function Say($m, $c = 'Gray') { Write-Host $m -ForegroundColor $c }
# VODKA ou Tequila. No Tequila vale o launcher: a pasta native dele tambem tem um tequila.exe
function Test-Vodka($p) { $p -and ((Test-Path -LiteralPath (Join-Path $p 'vodka.exe')) -or (Test-Path -LiteralPath (Join-Path $p 'tequila-launcher.exe'))) }
if (-not (Test-Vodka $Vodka)) {
    $Vodka = ''
    $d = $Pkg
    while ($d) { if (Test-Vodka $d) { $Vodka = $d; break }; $d = Split-Path -Parent $d }
}
if (-not $Vodka) {
    $p = Get-Process vodka-launcher, vodka, tequila-launcher -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($p -and $p.Path) { $Vodka = Split-Path -Parent $p.Path }
}
if (-not (Test-Vodka $Vodka)) {
    Say 'Escolha a pasta do VODKA ou do Tequila (a que tem o vodka.exe ou o tequila-launcher.exe)...' Yellow
    Add-Type -AssemblyName System.Windows.Forms
    while ($true) {
        $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
        $dlg.Description = 'Painel do Carro: escolha a pasta do VODKA ou do Tequila (a que tem o vodka.exe ou o tequila-launcher.exe)'
        $dlg.ShowNewFolderButton = $false
        if ($dlg.ShowDialog() -ne 'OK') { Say 'Cancelado.' Red; exit 1 }
        if (Test-Vodka $dlg.SelectedPath) { $Vodka = $dlg.SelectedPath; break }
        if (Test-Vodka (Join-Path $dlg.SelectedPath 'VODKA')) { $Vodka = Join-Path $dlg.SelectedPath 'VODKA'; break }
        [System.Windows.Forms.MessageBox]::Show('Essa pasta nao tem o vodka.exe nem o tequila-launcher.exe. Escolha a pasta do VODKA ou do Tequila.', 'Painel do Carro') | Out-Null
    }
}
$Vodka = (Resolve-Path -LiteralPath $Vodka).ProviderPath.TrimEnd('\')
Say "Pasta encontrada: $Vodka" Green
if (Get-Process vodka, tequila, game_scarlett_master -ErrorAction SilentlyContinue) { Say 'Feche o jogo e rode de novo.' Red; exit 1 }

foreach ($p in "$Vodka\scripts\painel_carro.luau", "$Vodka\scripts\painel_carro", "$Vodka\scripts\.data\painel_carro.json") {
    if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Recurse -Force; Say "removido: $p" }
}
Say 'Painel do Carro desinstalado.' Green
