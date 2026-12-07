#!/bin/bash
# Host Nina (WIN), windowed, ENGINE PATCHED
set -e
cd "$(dirname "$0")"
rm -f coop_server.log coop_host.log
exec ./run_windowed.sh \
  +ErrorLog 1 +AlwaysFlushLog 1 +errorlogfile coop_host.log \
  "$@"
