#!/bin/bash
# Load balancer NGINX (round-robin)
set -e
cat > /etc/nginx/sites-available/default <<'EOF'
upstream backend {
    server 192.168.20.10;
    server 192.168.20.11;
}
server {
    listen 80;
    location / {
        proxy_pass http://backend;
    }
}
EOF
nginx -t
service nginx restart
