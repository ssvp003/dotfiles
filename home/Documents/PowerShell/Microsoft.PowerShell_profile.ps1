$env:LS_COLORS = (vivid generate ayu)

# Prompt
function prompt {
    $drive = $pwd.Drive.Name
    $dir = if ($pwd.Path -eq $HOME) { "~" } else { Split-Path -Leaf (Get-Location) }

    Write-Host "PS ${drive}:\$dir >" -NoNewLine
    return " "
}

# PSReadLineの設定
Set-PSReadLineOption -HistorySavePath "C:\Users\yamag\Documents\PowerShell\PSReadLine\ConsoleHost_history.txt"

# エイリアスの一括登録(関数のラッパーにせず Set-Alias を優先)
$aliases = @{
    'edit' = "C:\Users\yamag\AppData\Local\Microsoft\WinGet\Packages\Microsoft.Edit_Microsoft.Winget.Source_8wekyb3d8bbwe\edit-2.0.0-x86_64-windows\edit.exe"
    'cat'  = 'bat'
    'find' = 'fd'
    'top'  = 'btm'
    'vim'  = 'nvim'
    'ping' = 'gping'
    'man'  = 'tldr'
    'grep' = 'rg'
    'act'  = 'genact'
}

foreach ($name in $aliases.Keys) {
    if (Test-Path "alias:\$name") { Remove-Item "alias:\$name" -Force -ErrorAction SilentlyContinue }
    Set-Alias -Name $name -Value $aliases[$name] -Scope Global
}

# Tab キーをメニュー補完（MenuComplete）に設定
Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete

# Carapace の補完スクリプトを読み込み
carapace _carapace | Out-String | Invoke-Expression


# 4. 引数を受け取る高度なコマンドの関数化
# 不要なエイリアス削除を減らし、シンプルな関数定義にしています
if (Test-Path "alias:\tree") { Remove-Item alias:\tree -Force -ErrorAction SilentlyContinue }
function global:tree { eza -h --tree --icons --git --level=2 --no-user --no-symlinks $args }

if (Test-Path "alias:\du") { Remove-Item alias:\du -Force -ErrorAction SilentlyContinue }
function global:du { dust --reverse $args }

if (Test-Path "alias:\ps") { Remove-Item alias:\ps -Force -ErrorAction SilentlyContinue }
function global:ps { procs --pager disable --sortd MEM $args }

# zoxide
Invoke-Expression (& { (zoxide init powershell --cmd cd | Out-String) })

# mise
if (Get-Command mise -ErrorAction SilentlyContinue) {
  (&mise activate pwsh) | Out-String | Invoke-Expression
}
