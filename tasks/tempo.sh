#!/bin/bash
# Task: paw_grafana_grafana::tempo
# Executes Ansible role: tempo

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
TEMPO_VERSION=$(echo "$INPUT" | jq -r '.tempo_version // empty')
TEMPO_UNINSTALL=$(echo "$INPUT" | jq -r '.tempo_uninstall // empty')
TEMPO_DOWNLOAD_URL_RPM=$(echo "$INPUT" | jq -r '.tempo_download_url_rpm // empty')
TEMPO_DOWNLOAD_URL_DEB=$(echo "$INPUT" | jq -r '.tempo_download_url_deb // empty')
TEMPO_WORKING_PATH=$(echo "$INPUT" | jq -r '.tempo_working_path // empty')
TEMPO_HTTP_LISTEN_PORT=$(echo "$INPUT" | jq -r '.tempo_http_listen_port // empty')
TEMPO_HTTP_LISTEN_ADDRESS=$(echo "$INPUT" | jq -r '.tempo_http_listen_address // empty')
TEMPO_LOG_LEVEL=$(echo "$INPUT" | jq -r '.tempo_log_level // empty')
TEMPO_REPORT_USAGE=$(echo "$INPUT" | jq -r '.tempo_report_usage // empty')
TEMPO_MULTITENANCY_ENABLED=$(echo "$INPUT" | jq -r '.tempo_multitenancy_enabled // empty')
TEMPO_SERVER=$(echo "$INPUT" | jq -r '.tempo_server // empty')
TEMPO_QUERY_FRONTEND=$(echo "$INPUT" | jq -r '.tempo_query_frontend // empty')
TEMPO_DISTRIBUTOR=$(echo "$INPUT" | jq -r '.tempo_distributor // empty')
TEMPO_METRICS_GENERATOR=$(echo "$INPUT" | jq -r '.tempo_metrics_generator // empty')
TEMPO_STORAGE=$(echo "$INPUT" | jq -r '.tempo_storage // empty')
TEMPO_OVERRIDES=$(echo "$INPUT" | jq -r '.tempo_overrides // empty')

# Build extra-vars string
[ -n "$TEMPO_VERSION" ] && EXTRA_VARS="$EXTRA_VARS tempo_version=$TEMPO_VERSION"
[ -n "$TEMPO_UNINSTALL" ] && EXTRA_VARS="$EXTRA_VARS tempo_uninstall=$TEMPO_UNINSTALL"
[ -n "$TEMPO_DOWNLOAD_URL_RPM" ] && EXTRA_VARS="$EXTRA_VARS tempo_download_url_rpm=$TEMPO_DOWNLOAD_URL_RPM"
[ -n "$TEMPO_DOWNLOAD_URL_DEB" ] && EXTRA_VARS="$EXTRA_VARS tempo_download_url_deb=$TEMPO_DOWNLOAD_URL_DEB"
[ -n "$TEMPO_WORKING_PATH" ] && EXTRA_VARS="$EXTRA_VARS tempo_working_path=$TEMPO_WORKING_PATH"
[ -n "$TEMPO_HTTP_LISTEN_PORT" ] && EXTRA_VARS="$EXTRA_VARS tempo_http_listen_port=$TEMPO_HTTP_LISTEN_PORT"
[ -n "$TEMPO_HTTP_LISTEN_ADDRESS" ] && EXTRA_VARS="$EXTRA_VARS tempo_http_listen_address=$TEMPO_HTTP_LISTEN_ADDRESS"
[ -n "$TEMPO_LOG_LEVEL" ] && EXTRA_VARS="$EXTRA_VARS tempo_log_level=$TEMPO_LOG_LEVEL"
[ -n "$TEMPO_REPORT_USAGE" ] && EXTRA_VARS="$EXTRA_VARS tempo_report_usage=$TEMPO_REPORT_USAGE"
[ -n "$TEMPO_MULTITENANCY_ENABLED" ] && EXTRA_VARS="$EXTRA_VARS tempo_multitenancy_enabled=$TEMPO_MULTITENANCY_ENABLED"
[ -n "$TEMPO_SERVER" ] && EXTRA_VARS="$EXTRA_VARS tempo_server=$TEMPO_SERVER"
[ -n "$TEMPO_QUERY_FRONTEND" ] && EXTRA_VARS="$EXTRA_VARS tempo_query_frontend=$TEMPO_QUERY_FRONTEND"
[ -n "$TEMPO_DISTRIBUTOR" ] && EXTRA_VARS="$EXTRA_VARS tempo_distributor=$TEMPO_DISTRIBUTOR"
[ -n "$TEMPO_METRICS_GENERATOR" ] && EXTRA_VARS="$EXTRA_VARS tempo_metrics_generator=$TEMPO_METRICS_GENERATOR"
[ -n "$TEMPO_STORAGE" ] && EXTRA_VARS="$EXTRA_VARS tempo_storage=$TEMPO_STORAGE"
[ -n "$TEMPO_OVERRIDES" ] && EXTRA_VARS="$EXTRA_VARS tempo_overrides=$TEMPO_OVERRIDES"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags tempo $EXTRA_VARS_FLAG
