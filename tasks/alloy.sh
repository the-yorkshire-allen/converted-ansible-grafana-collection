#!/bin/bash
# Task: paw_grafana_grafana::alloy
# Executes Ansible role: alloy

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
ALLOY_VERSION=$(echo "$INPUT" | jq -r '.alloy_version // empty')
ALLOY_UNINSTALL=$(echo "$INPUT" | jq -r '.alloy_uninstall // empty')
ALLOY_EXPOSE_PORT=$(echo "$INPUT" | jq -r '.alloy_expose_port // empty')
ALLOY_GITHUB_API_URL=$(echo "$INPUT" | jq -r '.alloy_github_api_url // empty')
ALLOY_DOWNLOAD_URL_RPM=$(echo "$INPUT" | jq -r '.alloy_download_url_rpm // empty')
ALLOY_DOWNLOAD_URL_DEB=$(echo "$INPUT" | jq -r '.alloy_download_url_deb // empty')
ALLOY_READINESS_CHECK_USE_HTTPS=$(echo "$INPUT" | jq -r '.alloy_readiness_check_use_https // empty')
ALLOY_READINESS_CHECK_USE_PROXY=$(echo "$INPUT" | jq -r '.alloy_readiness_check_use_proxy // empty')
ALLOY_USER_GROUPS=$(echo "$INPUT" | jq -r '.alloy_user_groups // empty')
ALLOY_ENV_FILE_VARS=$(echo "$INPUT" | jq -r '.alloy_env_file_vars // empty')
ALLOY_SYSTEMD_OVERRIDE=$(echo "$INPUT" | jq -r '.alloy_systemd_override // empty')
ALLOY_CONFIG=$(echo "$INPUT" | jq -r '.alloy_config // empty')

# Build extra-vars string
[ -n "$ALLOY_VERSION" ] && EXTRA_VARS="$EXTRA_VARS alloy_version=$ALLOY_VERSION"
[ -n "$ALLOY_UNINSTALL" ] && EXTRA_VARS="$EXTRA_VARS alloy_uninstall=$ALLOY_UNINSTALL"
[ -n "$ALLOY_EXPOSE_PORT" ] && EXTRA_VARS="$EXTRA_VARS alloy_expose_port=$ALLOY_EXPOSE_PORT"
[ -n "$ALLOY_GITHUB_API_URL" ] && EXTRA_VARS="$EXTRA_VARS alloy_github_api_url=$ALLOY_GITHUB_API_URL"
[ -n "$ALLOY_DOWNLOAD_URL_RPM" ] && EXTRA_VARS="$EXTRA_VARS alloy_download_url_rpm=$ALLOY_DOWNLOAD_URL_RPM"
[ -n "$ALLOY_DOWNLOAD_URL_DEB" ] && EXTRA_VARS="$EXTRA_VARS alloy_download_url_deb=$ALLOY_DOWNLOAD_URL_DEB"
[ -n "$ALLOY_READINESS_CHECK_USE_HTTPS" ] && EXTRA_VARS="$EXTRA_VARS alloy_readiness_check_use_https=$ALLOY_READINESS_CHECK_USE_HTTPS"
[ -n "$ALLOY_READINESS_CHECK_USE_PROXY" ] && EXTRA_VARS="$EXTRA_VARS alloy_readiness_check_use_proxy=$ALLOY_READINESS_CHECK_USE_PROXY"
[ -n "$ALLOY_USER_GROUPS" ] && EXTRA_VARS="$EXTRA_VARS alloy_user_groups=$ALLOY_USER_GROUPS"
[ -n "$ALLOY_ENV_FILE_VARS" ] && EXTRA_VARS="$EXTRA_VARS alloy_env_file_vars=$ALLOY_ENV_FILE_VARS"
[ -n "$ALLOY_SYSTEMD_OVERRIDE" ] && EXTRA_VARS="$EXTRA_VARS alloy_systemd_override=$ALLOY_SYSTEMD_OVERRIDE"
[ -n "$ALLOY_CONFIG" ] && EXTRA_VARS="$EXTRA_VARS alloy_config=$ALLOY_CONFIG"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags alloy $EXTRA_VARS_FLAG
