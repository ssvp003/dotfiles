$apps = @(
    "OpenJS.NodeJS",
    "WinSCP.WinSCP",
    "WerWolv.ImHex"
)

foreach ($app in $apps)
{
    Write-Host "==> Installing: $app"
    winget install --id $app -e --silent --accept-source-agreements --accept-package-agreements --no-upgrade
}

Write-Host "=== All installations finished ===" -ForegroundColor Green
