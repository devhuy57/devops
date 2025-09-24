#!/bin/bash

# Exit khi gặp lỗi
set -e

# Update hệ thống
echo "👉 Updating system..."
sudo apt update && sudo apt upgrade -y

# Cài đặt Nginx
echo "👉 Installing Nginx..."
sudo apt install nginx -y

# Cho phép Nginx trong tường lửa
echo "👉 Configuring firewall..."
sudo ufw allow 'Nginx Full'
sudo ufw reload

# Cài đặt Certbot và plugin cho Nginx
echo "👉 Installing Certbot..."
sudo apt install certbot python3-certbot-nginx -y

# Hướng dẫn người dùng tạo SSL
echo "✅ Installation completed!"
echo "👉 To issue SSL certificate, run:"
echo "    sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com"
echo "👉 To auto-renew SSL, run:"
echo "    sudo systemctl enable certbot.timer"
