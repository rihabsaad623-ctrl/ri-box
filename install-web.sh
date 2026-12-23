#!/bin/bash
# Installation et configuration automatique de NGINX
set -e

if ! command -v nginx >/dev/null; then
  apt-get update
  apt-get install -y nginx
fi

echo "<h1>Serveur : $(hostname)</h1>" > /var/www/html/index.html
nginx -t
service nginx restart
