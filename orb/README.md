
# Setup
1. Install orb desktop
1. 
2. 
```bash
orb create ubuntu:resolute claude1 --user red --isolated -c ubuntu-claude.yaml --cpus 2 --memory 8G --disk 32G
```

orb delete claude1


# help
- --isolated: turns off OrbStack's usual Mac integration. Compared with a normal machine, it has no /mnt/mac mount, it can't reach the macOS host over the network or run mac commands, it doesn't forward your SSH agent by default
- --isolate-network locks things down further. It blocks access to other OrbStack machines and host IPs but keeps internet access.


# manual steps
- install golang
- sudo usermod -aG docker red
- curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin UV_NO_MODIFY_PATH=1 sh
- uv python install --preview --default 3.14
- uv python update-shell
- curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.42.0/install.sh | bash
- nvm install --lts
- curl -fsSL https://claude.ai/install.sh | bash
- 
