#!/bin/bash

player=$(playerctl -l 2>/dev/null | grep -i '^chromium\.instance' | head -n 1)

artist=$(playerctl -p "$player" metadata artist 2>/dev/null)
title=$(playerctl -p "$player" metadata title 2>/dev/null)

if [[ -z "$artist" && -z "$title" ]]; then
    printf '{"text":"󰝚 Нет музыки","tooltip":"Яндекс Музыка"}\n'
    exit 0
fi

artist=${artist:-Неизвестный исполнитель}
title=${title:-Неизвестный трек}

# Полный текст в подсказке, короткий — на панели
tooltip="$artist — $title"
text="󰝚 $artist — $title"

# Ограничиваем длину отображения
if (( ${#text} > 45 )); then
    text="${text:0:42}..."
fi

# Корректно экранируем JSON
export TEXT="$text"
export TOOLTIP="$tooltip"

python -c 'import json, os; print(json.dumps({"text": os.environ["TEXT"], "tooltip": os.environ["TOOLTIP"]}, ensure_ascii=False))'