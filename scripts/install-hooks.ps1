$ErrorActionPreference = 'Stop'

git rev-parse --is-inside-work-tree *> $null
if ($LASTEXITCODE -ne 0) {
    throw 'Este diretorio nao e um repositorio Git. Execute "git init" antes de instalar os hooks.'
}

git config core.hooksPath .githooks
if ($LASTEXITCODE -ne 0) {
    throw 'Nao foi possivel configurar core.hooksPath.'
}

Write-Host 'Hooks locais configurados em .githooks.'
