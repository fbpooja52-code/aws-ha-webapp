#!/bin/bash
set -e

APP_DIR="/var/www/aws-ha-webapp"

if command -v dnf >/dev/null 2>&1; then
    dnf install -y python3 python3-pip
else
    yum install -y python3 python3-pip
fi

python3 -m venv "$APP_DIR/venv"

"$APP_DIR/venv/bin/pip" install --upgrade pip

"$APP_DIR/venv/bin/pip" install -r "$APP_DIR/requirements.txt"

echo "Application dependencies installed"
