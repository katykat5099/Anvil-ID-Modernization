$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$mcpRoot = Resolve-Path (Join-Path $repoRoot "..")
$patchPath = Resolve-Path (Join-Path $repoRoot "patches\aim-mcp43-b173.patch")

$clientSource = Join-Path $mcpRoot "src\minecraft"
$serverSource = Join-Path $mcpRoot "src\minecraft_server"
$runtimeDir = Join-Path $mcpRoot "runtime"
$confDir = Join-Path $mcpRoot "conf"

if (!(Test-Path $clientSource) -or !(Test-Path $serverSource) -or !(Test-Path $runtimeDir) -or !(Test-Path $confDir)) {
    throw "Could not find a valid MCP workspace. Clone AIM inside the root of a clean MCP 4.3 Beta 1.7.3 workspace, then run this script from AIM\scripts."
}

Push-Location $mcpRoot
try {
    git apply --check $patchPath
    git apply $patchPath
    Write-Host "AIM patch applied successfully."
}
finally {
    Pop-Location
}
