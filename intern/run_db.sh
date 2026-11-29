#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
# Xoá container cũ nếu đang tồn tại
docker rm -f db-thu 2>/dev/null || true

# Chạy container PostgreSQL
docker run -d \
  --name db-thu \
  -p 5433:5432 \
  -e POSTGRES_DB=shoplite \
  -e POSTGRES_USER=shoplite \
  -e POSTGRES_PASSWORD=thu123 \
  -v pgdata-thu:/var/lib/postgresql/data \
  --restart unless-stopped \
  postgres:16-alpine