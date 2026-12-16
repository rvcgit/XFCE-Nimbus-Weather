#!/usr/bin/env sh
##xfce-nimbus weather reader

SNAPSHOT="$HOME/.local/share/nimbuscore-weather/weather_snapshot.json"

if [ ! -f "$SNAPSHOT" ]; then
    echo "<txt>Nimbus</txt>"
    exit 0
fi

python3 - "$SNAPSHOT" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as f:
    data = json.load(f)

current = data["current"]
icon = current["weather_icon"]
temp = round(current["temperature"])
feels = round(current["apparent_temperature"])

wind = data["wind"]
aqi = data["aqi"]["value"]
aqi_condition = data["aqi"]["condition"]
wind_icon = ""

forecast = data["forecast"][:3]

print(f"<txt>{icon} {temp}°C</txt>")

print("""<tool>
<b>Nimbus Climate</b>
Feels like: {}°C
Wind: {} {}
AQI: {} · {}
{}
</tool>""".format(
    feels,
    wind_icon, wind,
    aqi, aqi_condition,
    "\n".join(forecast)
))
PY
