#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# generate-dev-cert.sh — Gjeneron nje CA lokale zhvillimi + certifikate SAN
# per: IP:192.168.200.47, klubet.harryfultz.local dhe storage.klubet.harryfultz.local.
#
# Per prodhim: perdorni certifikata te leshuara nga CA e brendshme e shkolles!
# ==============================================================================

CERT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/certs"
APP_DOMAIN="${APP_DOMAIN:-klubet.harryfultz.local}"
STORAGE_DOMAIN="${STORAGE_DOMAIN:-storage.klubet.harryfultz.local}"
# IP e gatewayC qe perfshihet ne SAN per akses direkt me https://192.168.200.47
GATEWAY_IP="${GATEWAY_IP:-192.168.200.47}"
DAYS_CA="${DAYS_CA:-1825}"
DAYS_CERT="${DAYS_CERT:-825}"

mkdir -p "$CERT_DIR"

if [[ -f "$CERT_DIR/fullchain.pem" && -f "$CERT_DIR/privkey.pem" ]]; then
  echo "[certs] Certifikatat ekzistojne tashme ne $CERT_DIR. Hiqini manualisht per rigjenerim."
  exit 0
fi

# 1. Krijo CA lokale nese nuk ekziston
if [[ ! -f "$CERT_DIR/ca.key" || ! -f "$CERT_DIR/ca.crt" ]]; then
  echo "[certs] Po krijoj CA lokale zhvillimi..."
  openssl genrsa -out "$CERT_DIR/ca.key" 4096
  openssl req -x509 -new -nodes \
    -key "$CERT_DIR/ca.key" \
    -sha256 -days "$DAYS_CA" \
    -subj "/C=AL/O=HarryFultz/CN=HarryFultz-Klubet-Dev-CA" \
    -out "$CERT_DIR/ca.crt"
  chmod 600 "$CERT_DIR/ca.key"
fi

# 2. Krijo celesin dhe CSR per serverin
openssl genrsa -out "$CERT_DIR/privkey.pem" 2048
openssl req -new \
  -key "$CERT_DIR/privkey.pem" \
  -subj "/C=AL/O=HarryFultz/CN=${APP_DOMAIN}" \
  -out "$CERT_DIR/server.csr"

# 3. Konfigurimi SAN (te dy domenet)
cat > "$CERT_DIR/san.ext" <<EOF
authorityKeyIdentifier=keyid,issuer
basicConstraints=CA:FALSE
keyUsage = digitalSignature, nonRepudiation, keyEncipherment, dataEncipherment
extendedKeyUsage = serverAuth
subjectAltName = @alt_names

[alt_names]
DNS.1 = ${APP_DOMAIN}
DNS.2 = ${STORAGE_DOMAIN}
IP.1 = ${GATEWAY_IP}
EOF

# 4. Nenshkruaj certifikaten me CA lokale
openssl x509 -req \
  -in "$CERT_DIR/server.csr" \
  -CA "$CERT_DIR/ca.crt" \
  -CAkey "$CERT_DIR/ca.key" \
  -CAcreateserial \
  -out "$CERT_DIR/server.crt" \
  -days "$DAYS_CERT" \
  -sha256 \
  -extfile "$CERT_DIR/san.ext"

cat "$CERT_DIR/server.crt" "$CERT_DIR/ca.crt" > "$CERT_DIR/fullchain.pem"
rm -f "$CERT_DIR/server.csr" "$CERT_DIR/san.ext" "$CERT_DIR/server.crt" "$CERT_DIR/ca.srl"
chmod 600 "$CERT_DIR/privkey.pem"
chmod 644 "$CERT_DIR/fullchain.pem" "$CERT_DIR/ca.crt"

echo "[certs] U gjeneruan me sukses:"
echo "  - $CERT_DIR/fullchain.pem (SAN: ${APP_DOMAIN}, ${STORAGE_DOMAIN}, IP:${GATEWAY_IP})"
echo "  - $CERT_DIR/privkey.pem"
echo "  - $CERT_DIR/ca.crt (instalojeni si Trusted Root ne pajisjet e testimit)"
