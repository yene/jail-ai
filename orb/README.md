
# Setup
Install orb desktop.

> Make sure to always run with `--isolated` or you give full permissiosn to the filesystem
  
```bash
# create your base vm, log in and do a setup you like
orb create ubuntu:resolute claude-base --user claude --isolated -c ubuntu-claude.yaml --cpus 2 --memory 4G --disk 12G
orb -m claude-base sudo usermod -aG docker claude
orb -m claude-base
orb stop claude-base

# create a clone
orb clone claude-base claude001

# mount a folder a and start working
orb config set machine.claude001.mounts "$(pwd):/work"
orb -m claude001
orb -m claude001 bash -c 'cd /work && claude remote-control --name claude001'

# delete machine when not needed anymore
orb delete claude001
```

# help
- --isolated: turns off OrbStack's usual Mac integration. Compared with a normal machine, it has no /mnt/mac mount, it can't reach the macOS host over the network or run mac commands, it doesn't forward your SSH agent by default
- --isolate-network locks things down further. It blocks access to other OrbStack machines and host IPs but keeps internet access.
