#!/bin/bash

LOCATION="$WEATHER_LOCATION"
API_KEY="$WEATHER_API_KEY"
API_URL="https://api.weatherapi.com/v1/current.json?key=$API_KEY&q=${LOCATION// /\%20}&aqi=no"

DOLLAR_API_URL="https://dolarapi.com/v1/dolares/blue"

CACHE_FOLD="$HOME/.cache"
CACHE_TTL=1800 # Seconds

declare -A WEATHER_ICONS=(
    [1000]=""
    [1003]=""
    [1006]=""
    [1009]=""
    [1030]=""
    [1135]=""
    [1147]=""
    [1063]=""
    [1150]=""
    [1153]=""
    [1180]=""
    [1183]=""
    [1240]=""
    [1186]=""
    [1189]=""
    [1192]=""
    [1195]=""
    [1243]=""
    [1246]=""
    [1072]=""
    [1168]=""
    [1171]=""
    [1198]=""
    [1201]=""
    [1066]=""
    [1114]=""
    [1117]=""
    [1210]=""
    [1213]=""
    [1216]=""
    [1219]=""
    [1222]=""
    [1225]=""
    [1255]=""
    [1258]=""
    [1069]=""
    [1204]=""
    [1207]=""
    [1237]=""
    [1249]=""
    [1252]=""
    [1261]=""
    [1264]=""
    [1087]=""
    [1273]=""
    [1276]=""
    [1279]=""
    [1282]=""
)

user_option=$1

get_updates() {
    local count=$(checkupdates 2>/dev/null | wc -l)
    echo "$count"
}

fetch_weather() {
    response=$(curl -s $API_URL)
    echo "$response"
}

get_weather() {
    CACHE_FILE="$CACHE_FOLD/tmux_weather"
    if [[ -f "$CACHE_FILE" ]]; then
        diff=$(($(date +%s) - $(stat -c %Y "$CACHE_FILE")))
        if [[ $diff -lt $CACHE_TTL ]]; then
            cached_info=$(cat "$CACHE_FILE")
            if [[ -n "$cached_info" ]]; then
                echo "$cached_info"
                return
            fi
        fi
    fi
    data=$(fetch_weather)
    echo "$data" >"$CACHE_FILE"
    echo "$data"
}

get_weather_temp() {
    echo $(get_weather) | jq -r ".current.temp_c"
}

get_weather_humidity() {
    echo $(get_weather) | jq -r ".current.humidity"
}

get_weather_icon() {
    condition_code=$(echo $(get_weather) | jq -r ".current.condition.code")
    echo "${WEATHER_ICONS[$condition_code]:-}"
}

fetch_dollar_blue() {
    response=$(curl -s "$DOLLAR_API_URL")
    echo "$response"
}

get_dollar_blue() {
    CACHE_FILE="$CACHE_FOLD/tmux_dollar"
    if [[ -f "$CACHE_FILE" ]]; then
        diff=$(($(date +%s) - $(stat -c %Y "$CACHE_FILE")))
        if [[ $diff -lt $CACHE_TTL ]]; then
            cached_info=$(cat "$CACHE_FILE")
            if [[ -n "$cached_info" ]]; then
                echo "$cached_info"
                return
            fi
        fi
    fi
    data=$(fetch_dollar_blue)
    echo "$data" >"$CACHE_FILE"
    echo "$data"
}

get_dollar_blue_price() {
    echo $(echo $(get_dollar_blue) | jq -r ".venta")
}

echo " $(get_dollar_blue_price)  $(get_weather_icon) $(get_weather_temp)°  󰚰 $(get_updates) "
