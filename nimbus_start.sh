#!/usr/bin/env sh

ENGINE="$HOME/.bin/weather_air_engine.py"

while true; do
    # Wait until internet connectivity is available
    until curl -fsS --connect-timeout 5 --max-time 10 \
        https://www.google.com/generate_204 >/dev/null 2>&1
    do
        sleep 60
    done

    # Refresh climate data
    python3 "$ENGINE" --once

    # Wait 15 minutes before next refresh
    sleep 900
done
