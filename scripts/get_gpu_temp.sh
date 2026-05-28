#!/bin/env bash

max_temp=$1
temp=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader)
percent=$( printf '%.0f' $(bc <<< "scale=1; ( $temp/$max_temp )*100") )

warning=$( printf '%.0f' $(bc <<< "scale=1; (0.83*$max_temp)") )
critical=$( printf '%.0f' $(bc <<< "scale=1; (0.9444*$max_temp)") )

class=""
if [ $percent -gt $warning ] && [ $percent -lt $critical ]; then
    class="warning"
elif [ $percent -gt $critical ]; then
    class="critical"
fi

f_temp=$( printf '%.0f' $(bc <<< "scale=1; ($temp*1.8)+32") )

echo "{\"text\":\"${temp}\",\"percentage\":${percent},\"class\":\"$class\",\"tooltip\":\"GPU $f_temp°F\"}"

