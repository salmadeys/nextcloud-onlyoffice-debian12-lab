#!/bin/bash
echo "=== Cek Status ONLYOFFICE Docs ==="
curl -s http://192.168.1.79:8080/healthcheck && echo ""

echo "=== Cek Docker Container ==="
docker ps --filter "name=onlyoffice-docs"