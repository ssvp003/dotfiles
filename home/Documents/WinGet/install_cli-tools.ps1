$apps = @(
    "tldr-pages.tlrc",
    "dalance.procs",
    "eza-community.eza",
    "bootandy.dust",
    "orf.gping",
    "zyedidia.micro",
    "junegunn.fzf",
    "7zip.7zip",
    "Gyan.FFmpeg",
    "Neovide.Neovide",
    "Starship.Starship",
    "Microsoft.Coreutils",
    "sharkdp.bat"
)

foreach ($app in $apps)
{
    Write-Host "==> Installing: $app"
    winget install --id $app -e --silent --accept-source-agreements --accept-package-agreements --no-upgrade
}

Write-Host "=== All installations finished ===" -ForegroundColor Green
