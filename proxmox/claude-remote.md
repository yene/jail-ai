# Setup
```bash
PROJECT_NAME=XXX
sudo hostnamectl set-hostname claude-$PROJECT_NAME
sudo systemctl enable --now claude-rc@$PROJECT_NAME
mkdir -p projects/$PROJECT_NAME
cd projects/$PROJECT_NAME
claude # auth
claude remote-control # run once to approve
```

observe logs:journalctl -u claude-rc@PROJECT_NAME -f


# the service file
nano /etc/systemd/system/claude-rc@.service

```
# /etc/systemd/system/claude-rc@.service
[Unit]
Description=Claude Remote Control (%i)
After=network-online.target
Wants=network-online.target

[Service]
User=red
WorkingDirectory=/home/red/projects/%i
ExecStart=/home/red/.local/bin/claude remote-control --name "%i" --spawn same-dir
Restart=always
RestartSec=15

[Install]
WantedBy=multi-user.target
```
