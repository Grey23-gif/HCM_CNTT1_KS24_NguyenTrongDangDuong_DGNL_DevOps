#!/bin/sh
# Mục 4.1.3 – chạy PostgreSQL bằng image có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.

   set -e

   docker rm -f ps-csv 2>/dev/null || true

   docker run -d \
       --name ps-csv \
       --restart unless-stopped \
       -e POSTGRES_DB=shoplite \
       -e POSTGRES_USER=baocao \
       -e POSTGRES_PASSWORD=csv2026 \
       -p 5435:5432 \
       -v pgdata-thu:/var/lib/postgresql/data \
       postgres:15-alpine