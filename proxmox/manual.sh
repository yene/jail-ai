# take full disk: sudo lvextend -r -l +100%FREE /dev/ubuntu-vg/ubuntu-lv
# update system: sudo apt update && sudo apt full-upgrade -y
# sudo apt autoremove --purge
# sudo apt install -y qemu-guest-agent && sudo systemctl enable --now qemu-guest-agent
# sudo hostnamectl set-hostname PROJECT_NAME

sudo apt-get update && sudo apt-get install -y git curl jq unzip build-essential tmux sqlite3 gh nano vim

# install nvm nodejs
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm install --lts

# install python
curl -LsSf https://astral.sh/uv/install.sh | sh
uv python install 3.14 --default # alternative uv python update-shell

# install golang
wget https://go.dev/dl/go1.27.5.linux-amd64.tar.gz
sudo tar -C /usr/local -xzf go1.27.5.linux-amd64.tar.gz
rm go1.27.5.linux-amd64.tar.gz
echo 'export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin' >> ~/.profile

# install dotnet
sudo apt install -y dotnet-sdk-10.0

# install docker
sudo apt update && sudo apt install -y docker.io
sudo usermod -aG docker red

# timezone
sudo timedatectl set-timezone Europe/Zurich

# install Claude CLI
curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.profile && source ~/.profile
