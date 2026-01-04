#!/usr/bin/env bash
set -e

echo "=== Updating system ==="
sudo apt update
sudo apt -y upgrade

echo "=== Installing base packages ==="
sudo apt install -y \
    git \
    build-essential \
    dkms \
    curl \
    wget \
    ca-certificates \
    gnupg \
    lsb-release

echo "=== Installing Zsh & Alacritty ==="
sudo apt install -y zsh alacritty

echo "=== Installing Oh My Zsh ==="
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no sh -c \
        "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

echo "=== Setting Zsh as default shell ==="
if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)"
fi


if [[ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]]; then
    echo "=== Install Powerlevel10k and zsh plugins=== "
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
    git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
    git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting
    echo "=== Done ==="
fi


echo "=== Installing Rust (rustup) ==="
if ! command -v rustup >/dev/null 2>&1; then
    curl https://sh.rustup.rs -sSf | sh -s -- -y
fi
source "$HOME/.cargo/env"

echo "=== Installing Go ==="
if ! command -v go >/dev/null 2>&1; then
    GO_VERSION="1.25.5"
    wget https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz
    sudo rm -rf /usr/local/go
    sudo tar -C /usr/local -xzf go${GO_VERSION}.linux-amd64.tar.gz
    rm go${GO_VERSION}.linux-amd64.tar.gz
fi

if ! grep -q '/usr/local/go/bin' "$HOME/.profile"; then
    echo 'export PATH=$PATH:/usr/local/go/bin' >> "$HOME/.profile"
fi

echo "=== Installing uv (Python toolchain) ==="
if ! command -v uv >/dev/null 2>&1; then
    curl -Ls https://astral.sh/uv/install.sh | sh
fi

#echo "=== Installing Helix editor ==="
#sudo apt install -y helix

echo "=== Installing VS Code ==="
if ! command -v code >/dev/null 2>&1; then
    wget -qO- https://packages.microsoft.com/keys/microsoft.asc \
        | gpg --dearmor > microsoft.gpg
    sudo install -o root -g root -m 644 microsoft.gpg /usr/share/keyrings/
    rm microsoft.gpg

    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft.gpg] \
https://packages.microsoft.com/repos/code stable main" \
        | sudo tee /etc/apt/sources.list.d/vscode.list

    sudo apt update
    sudo apt install -y code
fi

echo "=== Done ==="
echo "Restart your terminal or log out/in for shell & PATH changes to apply."


# appearance 
sudo apt-get install unzip stow


if [[ $(fc-list | grep -i nerd | wc -l) -eq 0   ]];then
    echo "=== Install NerdFonts ==="
    mkdir -p ~/.local/share/fonts
    cd /tmp
    wget https://github.com/ryanoasis/nerd-fonts/releases/download/v3.4.0/Meslo.zip
    unzip Meslo.zip -d ~/.local/share/fonts/
    fc-cache -fv
    rm Meslo.zip
    echo "=== Done ==="
fi

echo "=== Install  some appearance things ==="
sudo apt-get install i3blocks rofi picom imagemagick feh lxappearance
uv tool install pywal


echo "=== Apply appearance ==="
if [[ ! -d ~/.dotfiles  ]];then
    git clone https://github.com/0xc0ff4e/dotfiles.git ~/.dotfiles
fi
cd ~/.dotfiles
# git checkout BRANCH

mv ~/.zshrc ~/.zshrc.bak

for cfg in */; do
  cfg=${cfg%/}
  stow $cfg
done

if [[ ! -d ~/.wallpaper ]]; then
    cp -r ./wallpaper ~/.wallpaper
fi
wal -i ~/.wallpaper/volcano.jpg
cd ~
echo "=== Done ==="

echo "=== Install some tools ==="
sudo apt-get install -y flameshot firefox-esr bat fzf openvpn
echo "=== Done ==="


if [[ ! -f ~/.local/bin/burpsuite ]]; then
    echo "=== Manually Install BurpSuite ==="
    echo " Visit https://portswigger.net/burp/documentation/desktop/getting-started/download-and-install"
fi

# install zellij
if ! command -v zellij >/dev/null 2>&1; then 
    curl -L --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash
    cargo binstall zellij
fi

# install helix
if ! command -v hx >/dev/null 2>&1; then
    wget https://github.com/helix-editor/helix/releases/download/25.07.1/helix-25.07.1-x86_64-linux.tar.xz
    tar -xvf helix-25.07.1-x86_64-linux.tar.xz
    rm helix-25.07.1-x86_64-linux.tar.xz
    install helix-25.07.1-x86_64-linux/hx ~/.local/bin
    mv helix-25.07.1-x86_64-linux/runtime ~/.config/helix
    rm -r helix-25.07.1-x86_64-linux

    uv tool install ruff
    uv tool install ty
fi

# install pentest tools...

