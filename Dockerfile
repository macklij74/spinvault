FROM nginx:alpine

RUN apk add --no-cache openssl

COPY index.html /usr/share/nginx/html/index.html

RUN cat <<'EOF' > /etc/nginx/conf.d/default.conf
server {
    listen 80;
    server_name _;
    return 301 https://$host:8443$request_uri;
}

server {
    listen 443 ssl;
    server_name _;

    ssl_certificate /etc/nginx/certs/spinvault.crt;
    ssl_certificate_key /etc/nginx/certs/spinvault.key;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;

    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }
}
EOF

RUN cat <<'EOF' > /docker-entrypoint.d/99-spinvault-ssl.sh
#!/bin/sh
set -e

CERT_DIR="/etc/nginx/certs"
CRT_FILE="$CERT_DIR/spinvault.crt"
KEY_FILE="$CERT_DIR/spinvault.key"

mkdir -p "$CERT_DIR"

if [ ! -f "$CRT_FILE" ] || [ ! -f "$KEY_FILE" ]; then
    echo "Generating self-signed TLS certificate for SpinVault..."
    openssl req -x509 -nodes -days 3650 -newkey rsa:2048 \
        -keyout "$KEY_FILE" \
        -out "$CRT_FILE" \
        -subj "/C=US/ST=Connecticut/L=Salem/O=SpinVault/CN=localhost" \
        -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
fi
EOF

RUN chmod +x /docker-entrypoint.d/99-spinvault-ssl.sh
