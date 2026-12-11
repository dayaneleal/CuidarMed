$ErrorActionPreference = 'Stop'

Write-Host 'Executando flutter analyze...'
flutter analyze
if ($LASTEXITCODE -ne 0) {
    throw 'A analise do Flutter falhou.'
}

Write-Host 'Executando flutter test...'
flutter test
if ($LASTEXITCODE -ne 0) {
    throw 'Os testes do Flutter falharam.'
}

Write-Host 'Validacoes locais concluidas.'
