#!/bin/sh
set -eu

HOSTNAME="$(hostname)"
echo "[$HOSTNAME] ouvindo em TCP:${PORT:-9000}..."

# Escuta TCP e, a cada conexão, imprime cada linha recebida prefixada pelo host
# reuseaddr: reusar porta; fork: aceita múltiplas conexões
while true; do
  socat -u TCP-LISTEN:${PORT:-9000},reuseaddr,fork - \
  | while IFS= read -r line; do
      printf "[%s] %s\n" "$HOSTNAME" "$line"
    done
done
