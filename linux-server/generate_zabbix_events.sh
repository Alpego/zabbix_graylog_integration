#!/bin/bash

LOG_FILE="/var/log/zabbix-test/load_events.log"
EXPERIMENT_ID="${1:-exp-default}"
COUNT="${2:-100}"
RATE="${3:-1}"

if ! [[ "$COUNT" =~ ^[0-9]+$ ]]; then
    echo "COUNT must be integer"
    exit 1
fi

if ! [[ "$RATE" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "RATE must be number"
    exit 1
fi

INTERVAL=$(awk "BEGIN {print 1/$RATE}")

for i in $(seq 1 "$COUNT"); do
    TEST_ID=$(printf "%s-%05d" "$EXPERIMENT_ID" "$i")

    echo "$(date --iso-8601=ns) ZBX_LOAD_PROBLEM experiment_id=${EXPERIMENT_ID} test_id=${TEST_ID} message='synthetic problem event'" >> "$LOG_FILE"

    sleep "$INTERVAL"

    echo "$(date --iso-8601=ns) ZBX_LOAD_RECOVERY experiment_id=${EXPERIMENT_ID} test_id=${TEST_ID} message='synthetic recovery event'" >> "$LOG_FILE"

    sleep "$INTERVAL"
done
