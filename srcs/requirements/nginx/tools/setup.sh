#!/bin/bash

# Create SSL directory if it doesn't exist
mkdir -p /etc/nginx/ssl

# Generate self-signed SSL certificate if it doesn't exist
if [ ! -f /etc/nginx/ssl/inception.crt ] || [ ! -f /etc/nginx/ssl/inception.key ]; then
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/nginx/ssl/inception.key \
        -out /etc/nginx/ssl/inception.crt \
        -subj "/C=TR/ST=KOCAELI/L=KOCAELI/O=42/OU=42/CN=${DOMAIN_NAME}/UID=${DOMAIN_NAME}"
fi

# Run nginx in foreground
exec nginx -g "daemon off;"
