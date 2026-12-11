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
    Write-Host "==> Installing: $app"
    winget install --id $app -e --silent --accept-source-agreements --accept-package-agreements --no-upgrade
}

Write-Host "=== All installations finished ===" -ForegroundColor Green