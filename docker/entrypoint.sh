#!/bin/sh
set -eu

if [ "${RUN_MIGRATIONS:-true}" != "false" ]; then
  node dist/package/cli.mjs migrate
fi

exec node dist/package/cli.mjs start --host "${HOST:-0.0.0.0}" --port "${PORT:-3000}"
