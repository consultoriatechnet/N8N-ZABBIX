#!/bin/bash

sendto="$1"
event_opdata="$2"
event_severity="$3"
event_time="$4"
event_date="$5"
item_name="$6"
host_name="$7"
host_conn="$8"
item_id="$9"
event_name="${10}"
event_recovery_time="${11}"
event_recovery_date="${12}"

n8n_url="https://n8n.consultoriatechnet.online/webhook/293cec49-5adb-49d1-a146-bdb7e6ee202d"

# Monta mensagem formatada
message="✅ NORMALIZADO: ${event_name}, ${event_time}/${event_date}✅"

# Envia POST para o n8n
curl -s -X POST -H "Content-Type: application/json" \
-d "{
  \"sendto\": \"$sendto\",
  \"status\": \"$event_opdata\",
  \"severity\": \"$event_severity\",
  \"time\": \"$event_time\",
  \"date\": \"$event_date\",
  \"item\": \"$item_name\",
  \"host\": \"$host_name\",
  \"ip\": \"$host_conn\",
  \"item_id\": \"$item_id\",
  \"event_name\": \"$event_name\",
  \"recovery_time\": \"$event_recovery_time\",
  \"recovery_date\": \"$event_recovery_date\",
  \"message\": \"$message\"
}" \
"$n8n_url"