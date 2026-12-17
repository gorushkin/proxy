#!/bin/sh
set -eu

container_name=${PROXY_CONTAINER_NAME:-proxy}

docker exec "$container_name" nginx -t
docker exec "$container_name" nginx -s reload
