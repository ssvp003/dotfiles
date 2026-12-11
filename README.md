# dotfiles
## Quick Setup
### macOS
```sh
brew install chezmoi
chezmoi init --apply git@github.com:ssvp003/dotfiles.git
```

### Linux
```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b $HOME/.local/bin
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
chezmoi init --apply git@github.com:ssvp003/dotfiles.git
```

### Windows
```powershell
winget install --id twpayne.chezmoi
chezmoi init --apply git@github.com:ssvp003/dotfiles.git
```
#### Install App Packages
```powershell
cd ~/Documents/WinGet
.\install_<package name>.ps1
```

## Update
```sh
# 最新設定を取り込む
chezmoi git pull
chezmoi update
```
