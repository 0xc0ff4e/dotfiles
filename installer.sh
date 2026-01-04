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
