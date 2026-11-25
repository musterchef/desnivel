#!/bin/bash
cd -- "$(dirname -- "$0")/../.." || exit 1
./.venv/bin/python -m desnivel.cli.launch_stage --config "prove/sessioni/ascolto-sviluppato.json" --without-weather
result=$?
read -r -p "Premi Invio per chiudere. "
exit "$result"
