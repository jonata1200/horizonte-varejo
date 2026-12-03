param(
    [string]$DataPath = (Join-Path $PSScriptRoot "Data")
)

$ErrorActionPreference = "Stop"

$projectRoot = $PSScriptRoot
$tmdlPath = Join-Path $projectRoot "Horizonte Varejo.SemanticModel\definition\expressions.tmdl"

if (-not (Test-Path $tmdlPath)) {
    throw "Arquivo de parametros nao encontrado: $tmdlPath"
}
if (-not (Test-Path $DataPath)) {
    throw "Pasta de dados nao encontrada: $DataPath"
}

$content = [System.IO.File]::ReadAllText($tmdlPath, [System.Text.Encoding]::UTF8)
$escaped = $DataPath.Replace('\', '\')
$pattern = 'expression PastaDados = ".*?"(?= meta)'
$replacement = 'expression PastaDados = "' + $escaped + '"'
$newContent = [regex]::Replace($content, $pattern, $replacement)

if ($newContent -eq $content) {
    Write-Host "PastaDados ja estava configurado ou o padrao nao foi encontrado."
} else {
    [System.IO.File]::WriteAllText($tmdlPath, $newContent, [System.Text.UTF8Encoding]::new($false))
    Write-Host "PastaDados atualizado para: $DataPath"
}

Write-Host "Abra o Horizonte Varejo.pbip no Power BI Desktop e clique em Atualizar agora."
