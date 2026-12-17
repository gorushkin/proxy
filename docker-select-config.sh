#!/bin/sh
set -eu

cert_dir=/etc/letsencrypt/live/gorushkinlab.ru

if [ -s "$cert_dir/fullchain.pem" ] && [ -s "$cert_dir/privkey.pem" ]; then
  cp /etc/nginx/nginx.tls.conf /etc/nginx/nginx.conf
else
  cp /etc/nginx/nginx.bootstrap.conf /etc/nginx/nginx.conf
fi

nginx -t
exec nginx -g 'daemon off;'
