# Jailing AI
My favorite is starting the AI in a simple VM and then telling it to install all the tools it needs. We tell the AI that it can use docker so it doesnt need to compile projects from scratch..
If something goes wrong we delete the VM.

Important part is we give very specific access or no access to the filesystem.
e.g. orbstack must be run with `--isolated` 

# Snippets
This is my flavor, I like these tools installed, how I would use it on my development machine.

```bash
apt-get update
apt-get install -y build-essential curl git tmux jq sqlite3 tree unzip ripgrep fd-find vim nano

# claude
curl -LsSf https://astral.sh/uv/install.sh | sh
claude remote-control --name "jailed-ai" --spawn same-dir

# antigravity
curl -fsSL https://antigravity.google/cli/install.sh | bash
agy remote-control start --name "jailed-ai"

# node
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash
nvm install --lts
ln -sf "$(dirname "$(nvm which current)")/npm" /usr/local/bin/npm
ln -sf "$(dirname "$(nvm which current)")/npx" /usr/local/bin/npx

# python
curl -LsSf https://astral.sh/uv/install.sh | sh
uv python install 3.15 --default 
ln -sf /root/.local/bin/uv /usr/local/bin/uv
ln -sf /root/.local/bin/uvx /usr/local/bin/uvx
ln -sf /root/.local/bin/python /usr/local/bin/python

# install dotnet, older version doesnt matter
sudo apt install -y dotnet-sdk-10.0

# install golang, older version doesnt matter
sudo apt install -y golang-go

# install docker
sudo apt install -y docker.io
sudo usermod -aG docker $(whoami)


```
