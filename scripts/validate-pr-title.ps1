[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Title
)

$pattern = '^(feat|fix|refactor|perf|docs|test|build|ci|chore)(\([a-z0-9][a-z0-9._-]*\))?!?: .{1,72}$'

if ($Title -notmatch $pattern) {
    Write-Error @"
Titulo de PR invalido: "$Title"

Use o formato Conventional Commits:
  feat(medication): adicionar busca por nome
  fix(notifications): corrigir agendamento
  refactor(history): simplificar filtros

Tipos aceitos: feat, fix, refactor, perf, docs, test, build, ci, chore.
O texto deve ter entre 1 e 72 caracteres.
"@
    exit 1
}

Write-Host "Titulo de PR valido: $Title"
