#!/bin/bash

lat=39.93
lon=-75.16
key=${OWM_API_KEY:?OWM_API_KEY not set}
not="current,minutely,hourly"

url="https://api.openweathermap.org/data/2.5/onecall?lat=$lat&lon=$lon&exclude=$not&appid=$key"
echo "$url"
curl -i "$url"
