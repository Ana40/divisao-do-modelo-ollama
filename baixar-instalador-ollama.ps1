param(
    [string]$Destino = (Join-Path (Get-Location) 'ollama-instalador'),
    [switch]$TestarUmaParte
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://github.com/Ana40/divisao-do-modelo-ollama/releases/download/ollama-windows-v0.40.19-20mb'
New-Item -ItemType Directory -Path $Destino -Force | Out-Null
$catalogPath = Join-Path $Destino 'SHA256-instalador.json'
Invoke-WebRequest -UseBasicParsing -Uri ($base + '/SHA256-instalador.json') -OutFile $catalogPath
$catalog = Get-Content -LiteralPath $catalogPath -Raw | ConvertFrom-Json
if ($catalog.version -ne 'v0.40.19' -or $catalog.installerSha256 -ne '8b5714e2516809bd8b95d136d42846df2d98b87df514cd5508eb69b5e5f43143') { throw 'Catalogo inesperado.' }
$parts = @($catalog.parts)
if ($parts.Count -ne 98) { throw 'Lista de partes incompleta.' }
if ($TestarUmaParte) { $parts = @($parts | Select-Object -First 1) }
$index = 0
foreach ($part in $parts) {
    $index++
    if ($part.name -notmatch '^OllamaSetup-v0\.40\.19\.7z\.\d{3}$' -or $part.sha256 -notmatch '^[a-f0-9]{64}$') { throw 'Nome ou hash de parte invalido.' }
    $target = Join-Path $Destino $part.name
    if ((Test-Path -LiteralPath $target) -and (Get-Item -LiteralPath $target).Length -eq $part.size -and (Get-FileHash -LiteralPath $target).Hash -eq $part.sha256) {
        Write-Host ("[$index/$($parts.Count)] Ja verificado: " + $part.name)
        continue
    }
    $temporary = $target + '.download'
    for ($attempt = 1; $attempt -le 4; $attempt++) {
        try {
            Write-Host ("[$index/$($parts.Count)] Baixando " + $part.name)
            Invoke-WebRequest -UseBasicParsing -Uri ($base + '/' + $part.name) -OutFile $temporary
            if ((Get-Item -LiteralPath $temporary).Length -ne $part.size -or (Get-FileHash -LiteralPath $temporary).Hash -ne $part.sha256) { throw 'Parte incompleta ou corrompida.' }
            Move-Item -LiteralPath $temporary -Destination $target -Force
            break
        } catch {
            if ($attempt -eq 4) { throw }
            Write-Host ('Tentando novamente: ' + $_.Exception.Message)
            Start-Sleep -Seconds (2 * $attempt)
        }
    }
}
if ($TestarUmaParte) {
    Write-Host 'Teste concluido. Execute sem -TestarUmaParte para baixar as demais partes.'
} else {
    Write-Host ('Todas as 98 partes foram verificadas em: ' + $Destino)
    Write-Host 'Abra OllamaSetup-v0.40.19.7z.001 no 7-Zip e extraia em uma pasta separada.'
    Write-Host 'Depois execute OllamaSetup.exe. Este script nao executa o instalador.'
    Write-Host ('SHA256 oficial do instalador extraido: ' + $catalog.installerSha256)
}
