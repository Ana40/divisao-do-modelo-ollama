param(
    [string]$Destino = (Join-Path (Get-Location) 'qwen2.5-coder-14b'),
    [switch]$TestarUmaParte
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$base = 'https://github.com/Ana40/divisao-do-modelo-ollama/releases/download/qwen2.5-coder-14b-20mb-v1'
New-Item -ItemType Directory -Path $Destino -Force | Out-Null
$catalogPath = Join-Path $Destino 'SHA256.json'
Invoke-WebRequest -UseBasicParsing -Uri ($base + '/SHA256.json') -OutFile $catalogPath
$catalog = Get-Content -LiteralPath $catalogPath -Raw | ConvertFrom-Json
$parts = @($catalog.parts)
if ($parts.Count -ne 450 -or $catalog.totalBytes -ne 8988138835L) { throw 'Catalogo inesperado.' }
if ($TestarUmaParte) { $parts = @($parts | Select-Object -First 1) }
$index = 0
foreach ($part in $parts) {
    $index++
    if ($part.name -notmatch '^qwen2\.5-coder-14b-ollama\.7z\.\d{3}$' -or $part.sha256 -notmatch '^[a-f0-9]{64}$') { throw 'Catalogo invalido.' }
    $target = Join-Path $Destino $part.name
    if ((Test-Path -LiteralPath $target) -and (Get-Item -LiteralPath $target).Length -eq $part.size -and (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -eq $part.sha256) {
        Write-Host ("[$index/$($parts.Count)] Ja verificado: " + $part.name)
        continue
    }
    $temporary = $target + '.download'
    $success = $false
    for ($attempt = 1; $attempt -le 4; $attempt++) {
        try {
            Write-Host ("[$index/$($parts.Count)] Baixando " + $part.name)
            Invoke-WebRequest -UseBasicParsing -Uri ($base + '/' + $part.name) -OutFile $temporary
            if ((Get-Item -LiteralPath $temporary).Length -ne $part.size -or (Get-FileHash -LiteralPath $temporary -Algorithm SHA256).Hash -ne $part.sha256) { throw 'Download incompleto ou corrompido.' }
            Move-Item -LiteralPath $temporary -Destination $target -Force
            $success = $true
            break
        } catch {
            if ($attempt -eq 4) { throw }
            Write-Host ('Tentando novamente: ' + $_.Exception.Message)
            Start-Sleep -Seconds (2 * $attempt)
        }
    }
    if (-not $success) { throw ('Falha: ' + $part.name) }
}
if ($TestarUmaParte) {
    Write-Host 'Primeira parte baixada e verificada. Execute novamente sem -TestarUmaParte para baixar as demais.'
} else {
    Write-Host ('As 450 partes foram verificadas em: ' + $Destino)
    Write-Host 'Abra qwen2.5-coder-14b-ollama.7z.001 no 7-Zip e extraia em uma pasta separada.'
    Write-Host 'Na pasta extraida, siga LEIA-ME.txt para restaurar no Ollama.'
}
