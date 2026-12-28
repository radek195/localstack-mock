$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    & docker compose --profile cli run --rm aws @args
    $result = $LASTEXITCODE
} finally {
    Pop-Location
}
exit $result
