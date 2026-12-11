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
    Write-Host "==> Uninstalling: $app" -ForegroundColor Red 
    winget uninstall --id $app -e --silent --accept-source-agreements --accept-package-agreements
}

Write-Host "=== All uninstallations finished ===" -ForegroundColor Green
