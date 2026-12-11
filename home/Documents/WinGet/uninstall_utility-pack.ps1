$apps = @(
    "FilesCommunity.Files",
    "Musescore.Musescore",
    "Audacity.Audacity",
    "ElementLabs.LMStudio",
    "ElementLabs.Bionic",
    "BlenderFoundation.Blender",
    "Nikse.SubtitleEdit",
    "OpenShot.OpenShot"
)

foreach ($app in $apps)
{
    Write-Host "==> Uninstalling: $app" -ForegroundColor Red 
    winget uninstall --id $app -e --silent --accept-source-agreements --accept-package-agreements
}

Write-Host "=== All uninstallations finished ===" -ForegroundColor Green