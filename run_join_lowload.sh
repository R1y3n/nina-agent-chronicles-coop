#!/bin/bash
# Join as second player coop mode
# Optional: COOP_VRAM_MB=1024 sets Wine's Direct3D VideoMemorySize for this prefix.
set -e
cd "$(dirname "$0")"
HOST_IP="${1:-127.0.0.1}"
LEVEL="${2:-1}"
export WINEPREFIX="${WINEPREFIX:-$HOME/.wine-nina-client}"
export WINEDEBUG="${WINEDEBUG:--all}"

if [ -n "$COOP_VRAM_MB" ]; then
  wine reg add 'HKCU\Software\Wine\Direct3D' /v VideoMemorySize /t REG_SZ /d "$COOP_VRAM_MB" /f >/dev/null 2>&1 || true
fi

CONFIG=coop_client_lowload.cfg
{
  cat autoexec.cfg
  printf '\r\n"OPTIMIZESURFACES" "0"\r\n"VSync" "0"\r\n"TripleBuffer" "0"\r\n'
  if [ "$LEVEL" -ge 2 ]; then
    printf '"32BITTEXTURES" "0"\r\n"AnisotropicFiltering" "0"\r\n"Trilinear" "0"\r\n"DETAILTEXTURES" "0"\r\n'
  fi
  if [ "$LEVEL" -ge 3 ]; then
    printf '"MaxTextureSize" "256"\r\n"MODELLOD" "0"\r\n"DetailLevel" "1"\r\n'
  fi
  printf 'rangebind "##keyboard" "##88" 0.000000 0.000000 "*Connect %s"\r\n' "$HOST_IP"
} > "$CONFIG"

rm -f coop_client.log coop_server.log
echo "client: level $LEVEL, F12 joins $HOST_IP:27888"
exec ./run_windowed.sh -config "$CONFIG" +launcheraction join \
  +ErrorLog 1 +AlwaysFlushLog 1 +errorlogfile coop_client.log
