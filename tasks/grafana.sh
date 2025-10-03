#!/bin/bash
# Task: paw_grafana_grafana::grafana
# Executes Ansible role: grafana

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
DISTROVARS=$(echo "$INPUT" | jq -r '.distrovars // empty')
PARAMS=$(echo "$INPUT" | jq -r '.params // empty')
GRAFANA_VERSION=$(echo "$INPUT" | jq -r '.grafana_version // empty')
GRAFANA_MANAGE_REPO=$(echo "$INPUT" | jq -r '.grafana_manage_repo // empty')
GRAFANA_YUM_REPO=$(echo "$INPUT" | jq -r '.grafana_yum_repo // empty')
GRAFANA_YUM_KEY=$(echo "$INPUT" | jq -r '.grafana_yum_key // empty')
GRAFANA_RHSM_SUBSCRIPTION=$(echo "$INPUT" | jq -r '.grafana_rhsm_subscription // empty')
GRAFANA_RHSM_REPO=$(echo "$INPUT" | jq -r '.grafana_rhsm_repo // empty')
GRAFANA_APT_RELEASE_CHANNEL=$(echo "$INPUT" | jq -r '.grafana_apt_release_channel // empty')
GRAFANA_APT_ARCH=$(echo "$INPUT" | jq -r '.grafana_apt_arch // empty')
GRAFANA_APT_REPO=$(echo "$INPUT" | jq -r '.grafana_apt_repo // empty')
GRAFANA_APT_KEY=$(echo "$INPUT" | jq -r '.grafana_apt_key // empty')
GRAFANA_USE_PROVISIONING=$(echo "$INPUT" | jq -r '.grafana_use_provisioning // empty')
GRAFANA_PROVISIONING_SYNCED=$(echo "$INPUT" | jq -r '.grafana_provisioning_synced // empty')
GRAFANA_PROVISIONING_DASHBOARDS_FROM_FILE_STRUCTURE=$(echo "$INPUT" | jq -r '.grafana_provisioning_dashboards_from_file_structure // empty')
GRAFANA_CAP_NET_BIND_SERVICE=$(echo "$INPUT" | jq -r '.grafana_cap_net_bind_service // empty')
GRAFANA_INI_DEFAULT=$(echo "$INPUT" | jq -r '.grafana_ini_default // empty')
GRAFANA_API_URL=$(echo "$INPUT" | jq -r '.grafana_api_url // empty')
GRAFANA_LDAP=$(echo "$INPUT" | jq -r '.grafana_ldap // empty')
GRAFANA_PLUGINS=$(echo "$INPUT" | jq -r '.grafana_plugins // empty')
GRAFANA_DASHBOARDS=$(echo "$INPUT" | jq -r '.grafana_dashboards // empty')
GRAFANA_DASHBOARDS_DIR=$(echo "$INPUT" | jq -r '.grafana_dashboards_dir // empty')
GRAFANA_ALERT_NOTIFICATIONS=$(echo "$INPUT" | jq -r '.grafana_alert_notifications // empty')
GRAFANA_ALERT_RESOURCES=$(echo "$INPUT" | jq -r '.grafana_alert_resources // empty')
GRAFANA_DATASOURCES=$(echo "$INPUT" | jq -r '.grafana_datasources // empty')
GRAFANA_API_KEYS=$(echo "$INPUT" | jq -r '.grafana_api_keys // empty')
GRAFANA_API_KEYS_DIR=$(echo "$INPUT" | jq -r '.grafana_api_keys_dir // empty')
GRAFANA_ENVIRONMENT=$(echo "$INPUT" | jq -r '.grafana_environment // empty')

# Build extra-vars string
[ -n "$DISTROVARS" ] && EXTRA_VARS="$EXTRA_VARS distrovars=$DISTROVARS"
[ -n "$PARAMS" ] && EXTRA_VARS="$EXTRA_VARS params=$PARAMS"
[ -n "$GRAFANA_VERSION" ] && EXTRA_VARS="$EXTRA_VARS grafana_version=$GRAFANA_VERSION"
[ -n "$GRAFANA_MANAGE_REPO" ] && EXTRA_VARS="$EXTRA_VARS grafana_manage_repo=$GRAFANA_MANAGE_REPO"
[ -n "$GRAFANA_YUM_REPO" ] && EXTRA_VARS="$EXTRA_VARS grafana_yum_repo=$GRAFANA_YUM_REPO"
[ -n "$GRAFANA_YUM_KEY" ] && EXTRA_VARS="$EXTRA_VARS grafana_yum_key=$GRAFANA_YUM_KEY"
[ -n "$GRAFANA_RHSM_SUBSCRIPTION" ] && EXTRA_VARS="$EXTRA_VARS grafana_rhsm_subscription=$GRAFANA_RHSM_SUBSCRIPTION"
[ -n "$GRAFANA_RHSM_REPO" ] && EXTRA_VARS="$EXTRA_VARS grafana_rhsm_repo=$GRAFANA_RHSM_REPO"
[ -n "$GRAFANA_APT_RELEASE_CHANNEL" ] && EXTRA_VARS="$EXTRA_VARS grafana_apt_release_channel=$GRAFANA_APT_RELEASE_CHANNEL"
[ -n "$GRAFANA_APT_ARCH" ] && EXTRA_VARS="$EXTRA_VARS grafana_apt_arch=$GRAFANA_APT_ARCH"
[ -n "$GRAFANA_APT_REPO" ] && EXTRA_VARS="$EXTRA_VARS grafana_apt_repo=$GRAFANA_APT_REPO"
[ -n "$GRAFANA_APT_KEY" ] && EXTRA_VARS="$EXTRA_VARS grafana_apt_key=$GRAFANA_APT_KEY"
[ -n "$GRAFANA_USE_PROVISIONING" ] && EXTRA_VARS="$EXTRA_VARS grafana_use_provisioning=$GRAFANA_USE_PROVISIONING"
[ -n "$GRAFANA_PROVISIONING_SYNCED" ] && EXTRA_VARS="$EXTRA_VARS grafana_provisioning_synced=$GRAFANA_PROVISIONING_SYNCED"
[ -n "$GRAFANA_PROVISIONING_DASHBOARDS_FROM_FILE_STRUCTURE" ] && EXTRA_VARS="$EXTRA_VARS grafana_provisioning_dashboards_from_file_structure=$GRAFANA_PROVISIONING_DASHBOARDS_FROM_FILE_STRUCTURE"
[ -n "$GRAFANA_CAP_NET_BIND_SERVICE" ] && EXTRA_VARS="$EXTRA_VARS grafana_cap_net_bind_service=$GRAFANA_CAP_NET_BIND_SERVICE"
[ -n "$GRAFANA_INI_DEFAULT" ] && EXTRA_VARS="$EXTRA_VARS grafana_ini_default=$GRAFANA_INI_DEFAULT"
[ -n "$GRAFANA_API_URL" ] && EXTRA_VARS="$EXTRA_VARS grafana_api_url=$GRAFANA_API_URL"
[ -n "$GRAFANA_LDAP" ] && EXTRA_VARS="$EXTRA_VARS grafana_ldap=$GRAFANA_LDAP"
[ -n "$GRAFANA_PLUGINS" ] && EXTRA_VARS="$EXTRA_VARS grafana_plugins=$GRAFANA_PLUGINS"
[ -n "$GRAFANA_DASHBOARDS" ] && EXTRA_VARS="$EXTRA_VARS grafana_dashboards=$GRAFANA_DASHBOARDS"
[ -n "$GRAFANA_DASHBOARDS_DIR" ] && EXTRA_VARS="$EXTRA_VARS grafana_dashboards_dir=$GRAFANA_DASHBOARDS_DIR"
[ -n "$GRAFANA_ALERT_NOTIFICATIONS" ] && EXTRA_VARS="$EXTRA_VARS grafana_alert_notifications=$GRAFANA_ALERT_NOTIFICATIONS"
[ -n "$GRAFANA_ALERT_RESOURCES" ] && EXTRA_VARS="$EXTRA_VARS grafana_alert_resources=$GRAFANA_ALERT_RESOURCES"
[ -n "$GRAFANA_DATASOURCES" ] && EXTRA_VARS="$EXTRA_VARS grafana_datasources=$GRAFANA_DATASOURCES"
[ -n "$GRAFANA_API_KEYS" ] && EXTRA_VARS="$EXTRA_VARS grafana_api_keys=$GRAFANA_API_KEYS"
[ -n "$GRAFANA_API_KEYS_DIR" ] && EXTRA_VARS="$EXTRA_VARS grafana_api_keys_dir=$GRAFANA_API_KEYS_DIR"
[ -n "$GRAFANA_ENVIRONMENT" ] && EXTRA_VARS="$EXTRA_VARS grafana_environment=$GRAFANA_ENVIRONMENT"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags grafana $EXTRA_VARS_FLAG
