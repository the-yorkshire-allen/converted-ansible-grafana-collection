#!/bin/bash
# Task: paw_grafana_grafana::mimir
# Executes Ansible role: mimir

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
MIMIR_VERSION=$(echo "$INPUT" | jq -r '.mimir_version // empty')
MIMIR_UNINSTALL=$(echo "$INPUT" | jq -r '.mimir_uninstall // empty')
MIMIR_DOWNLOAD_URL_RPM=$(echo "$INPUT" | jq -r '.mimir_download_url_rpm // empty')
MIMIR_DOWNLOAD_URL_DEB=$(echo "$INPUT" | jq -r '.mimir_download_url_deb // empty')
MIMIR_WORKING_PATH=$(echo "$INPUT" | jq -r '.mimir_working_path // empty')
MIMIR_RULER_ALERT_PATH=$(echo "$INPUT" | jq -r '.mimir_ruler_alert_path // empty')
ARCH_MAPPING=$(echo "$INPUT" | jq -r '.arch_mapping // empty')
MIMIR_RULER=$(echo "$INPUT" | jq -r '.mimir_ruler // empty')
MIMIR_ALERTMANAGER=$(echo "$INPUT" | jq -r '.mimir_alertmanager // empty')

# Build extra-vars string
[ -n "$MIMIR_VERSION" ] && EXTRA_VARS="$EXTRA_VARS mimir_version=$MIMIR_VERSION"
[ -n "$MIMIR_UNINSTALL" ] && EXTRA_VARS="$EXTRA_VARS mimir_uninstall=$MIMIR_UNINSTALL"
[ -n "$MIMIR_DOWNLOAD_URL_RPM" ] && EXTRA_VARS="$EXTRA_VARS mimir_download_url_rpm=$MIMIR_DOWNLOAD_URL_RPM"
[ -n "$MIMIR_DOWNLOAD_URL_DEB" ] && EXTRA_VARS="$EXTRA_VARS mimir_download_url_deb=$MIMIR_DOWNLOAD_URL_DEB"
[ -n "$MIMIR_WORKING_PATH" ] && EXTRA_VARS="$EXTRA_VARS mimir_working_path=$MIMIR_WORKING_PATH"
[ -n "$MIMIR_RULER_ALERT_PATH" ] && EXTRA_VARS="$EXTRA_VARS mimir_ruler_alert_path=$MIMIR_RULER_ALERT_PATH"
[ -n "$ARCH_MAPPING" ] && EXTRA_VARS="$EXTRA_VARS arch_mapping=$ARCH_MAPPING"
[ -n "$MIMIR_RULER" ] && EXTRA_VARS="$EXTRA_VARS mimir_ruler=$MIMIR_RULER"
[ -n "$MIMIR_ALERTMANAGER" ] && EXTRA_VARS="$EXTRA_VARS mimir_alertmanager=$MIMIR_ALERTMANAGER"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags mimir $EXTRA_VARS_FLAG
