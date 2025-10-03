#!/bin/bash
# Task: paw_grafana_grafana::promtail
# Executes Ansible role: promtail

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
PROMTAIL_VERSION=$(echo "$INPUT" | jq -r '.promtail_version // empty')
PROMTAIL_UNINSTALL=$(echo "$INPUT" | jq -r '.promtail_uninstall // empty')
PROMTAIL_HTTP_LISTEN_PORT=$(echo "$INPUT" | jq -r '.promtail_http_listen_port // empty')
PROMTAIL_HTTP_LISTEN_ADDRESS=$(echo "$INPUT" | jq -r '.promtail_http_listen_address // empty')
PROMTAIL_EXPOSE_PORT=$(echo "$INPUT" | jq -r '.promtail_expose_port // empty')
PROMTAIL_POSITIONS_PATH=$(echo "$INPUT" | jq -r '.promtail_positions_path // empty')
PROMTAIL_RUNTIME_MODE=$(echo "$INPUT" | jq -r '.promtail_runtime_mode // empty')
PROMTAIL_EXTRA_FLAGS=$(echo "$INPUT" | jq -r '.promtail_extra_flags // empty')
PROMTAIL_USER_APPEND_GROUPS=$(echo "$INPUT" | jq -r '.promtail_user_append_groups // empty')
PROMTAIL_DOWNLOAD_URL_RPM=$(echo "$INPUT" | jq -r '.promtail_download_url_rpm // empty')
PROMTAIL_DOWNLOAD_URL_DEB=$(echo "$INPUT" | jq -r '.promtail_download_url_deb // empty')
PROMTAIL_SERVER=$(echo "$INPUT" | jq -r '.promtail_server // empty')
PROMTAIL_POSITIONS=$(echo "$INPUT" | jq -r '.promtail_positions // empty')
PROMTAIL_CLIENTS=$(echo "$INPUT" | jq -r '.promtail_clients // empty')
PROMTAIL_SCRAPE_CONFIGS=$(echo "$INPUT" | jq -r '.promtail_scrape_configs // empty')

# Build extra-vars string
[ -n "$PROMTAIL_VERSION" ] && EXTRA_VARS="$EXTRA_VARS promtail_version=$PROMTAIL_VERSION"
[ -n "$PROMTAIL_UNINSTALL" ] && EXTRA_VARS="$EXTRA_VARS promtail_uninstall=$PROMTAIL_UNINSTALL"
[ -n "$PROMTAIL_HTTP_LISTEN_PORT" ] && EXTRA_VARS="$EXTRA_VARS promtail_http_listen_port=$PROMTAIL_HTTP_LISTEN_PORT"
[ -n "$PROMTAIL_HTTP_LISTEN_ADDRESS" ] && EXTRA_VARS="$EXTRA_VARS promtail_http_listen_address=$PROMTAIL_HTTP_LISTEN_ADDRESS"
[ -n "$PROMTAIL_EXPOSE_PORT" ] && EXTRA_VARS="$EXTRA_VARS promtail_expose_port=$PROMTAIL_EXPOSE_PORT"
[ -n "$PROMTAIL_POSITIONS_PATH" ] && EXTRA_VARS="$EXTRA_VARS promtail_positions_path=$PROMTAIL_POSITIONS_PATH"
[ -n "$PROMTAIL_RUNTIME_MODE" ] && EXTRA_VARS="$EXTRA_VARS promtail_runtime_mode=$PROMTAIL_RUNTIME_MODE"
[ -n "$PROMTAIL_EXTRA_FLAGS" ] && EXTRA_VARS="$EXTRA_VARS promtail_extra_flags=$PROMTAIL_EXTRA_FLAGS"
[ -n "$PROMTAIL_USER_APPEND_GROUPS" ] && EXTRA_VARS="$EXTRA_VARS promtail_user_append_groups=$PROMTAIL_USER_APPEND_GROUPS"
[ -n "$PROMTAIL_DOWNLOAD_URL_RPM" ] && EXTRA_VARS="$EXTRA_VARS promtail_download_url_rpm=$PROMTAIL_DOWNLOAD_URL_RPM"
[ -n "$PROMTAIL_DOWNLOAD_URL_DEB" ] && EXTRA_VARS="$EXTRA_VARS promtail_download_url_deb=$PROMTAIL_DOWNLOAD_URL_DEB"
[ -n "$PROMTAIL_SERVER" ] && EXTRA_VARS="$EXTRA_VARS promtail_server=$PROMTAIL_SERVER"
[ -n "$PROMTAIL_POSITIONS" ] && EXTRA_VARS="$EXTRA_VARS promtail_positions=$PROMTAIL_POSITIONS"
[ -n "$PROMTAIL_CLIENTS" ] && EXTRA_VARS="$EXTRA_VARS promtail_clients=$PROMTAIL_CLIENTS"
[ -n "$PROMTAIL_SCRAPE_CONFIGS" ] && EXTRA_VARS="$EXTRA_VARS promtail_scrape_configs=$PROMTAIL_SCRAPE_CONFIGS"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags promtail $EXTRA_VARS_FLAG
