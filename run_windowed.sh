#!/bin/bash
# Extra args are passed straight through, e.g.: ./run_windowed.sh +ErrorLog 1 +AlwaysFlushLog 1 +errorlogfile coop_engine.log
set -e
cd "$(dirname "$0")"

export WINEPREFIX="${WINEPREFIX:-$HOME/.wine-nina}"
export WINEDEBUG="${WINEDEBUG:--all}"

# 640x480 comes from autoexec.cfg (SCREENWIDTH/SCREENHEIGHT).
exec wine lithtech.exe \
  -rez Nina.rez -rez Epizod2.rez -rez Epizod3.rez -rez locale.rez \
  -windowtitle "Nina" \
  +windowed 1 \
  +alwaysfocused 1 \
  "$@"
