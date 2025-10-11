#!/bin/bash
set -euo pipefail

sudo apt update -y
sudo apt install -y socat

sudo cp -f apiService.sh /usr/bin/
sudo chmod +x /usr/bin/apiService.sh
sudo cp -f ./db.txt /usr/bin/

sudo touch /var/log/apiServer.log

sudo cp -f apiService.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable apiService.service
sudo systemctl start apiService.service
