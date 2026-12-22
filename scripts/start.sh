#!/bin/bash
set -e

APP_DIR="/var/www/aws-ha-webapp"

cat > /etc/systemd/system/aws-ha-webapp.service <<EOF
[Unit]
Description=AWS HA Flask Web Application
After=network.target

[Service]
User=root
WorkingDirectory=$APP_DIR
ExecStart=$APP_DIR/venv/bin/gunicorn --workers 2 --bind 0.0.0.0:8080 app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable aws-ha-webapp
systemctl restart aws-ha-webapp

echo "Application started on port 8080"
