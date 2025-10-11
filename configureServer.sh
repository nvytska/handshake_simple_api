#!/bin/bash
set -euo pipefail

sudo apt uptade -y
sudo apt install -y socat

sudo cp -f apiServer.sh /usr/bin/
sudo chmod +x /usr/bin/apiServer.sh
sudo cp -f ./db.txt /usr/bin/

sudo touch /var/log/apiServer.log

sudo cp -f apiServer.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable apiServer.service
sudo systemctl start apiServer.service