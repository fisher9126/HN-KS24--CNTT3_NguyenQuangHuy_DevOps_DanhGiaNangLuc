#!/bin/sh
# Mục 4.1.2 – chạy trang tĩnh bằng image nginx có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
NAME=web-tinh
HOST_PORT=8081
DIR=$(cd "$(dirname "$0")" && pwd)

docker rm -f "$NAME" >/dev/null 2>&1 || true
docker run -d --name "$NAME" --restart unless-stopped \
  -p "$HOST_PORT:80" \
  -v "$DIR/site:/usr/share/nginx/html:ro" \
  nginx:1.27-alpine