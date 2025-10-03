#!/bin/bash
# Task: paw_grafana_grafana::opentelemetry_collector
# Executes Ansible role: opentelemetry_collector

# Read JSON input from stdin and convert to extra-vars
INPUT=$(cat)
EXTRA_VARS=""

# Extract parameters from JSON input
OTEL_COLLECTOR_VERSION=$(echo "$INPUT" | jq -r '.otel_collector_version // empty')
OTEL_COLLECTOR_BINARY_URL=$(echo "$INPUT" | jq -r '.otel_collector_binary_url // empty')
OTEL_COLLECTOR_LATEST_URL=$(echo "$INPUT" | jq -r '.otel_collector_latest_url // empty')
ARCH_MAPPING=$(echo "$INPUT" | jq -r '.arch_mapping // empty')
OTEL_COLLECTOR_ARCH=$(echo "$INPUT" | jq -r '.otel_collector_arch // empty')
OTEL_COLLECTOR_SERVICE_NAME=$(echo "$INPUT" | jq -r '.otel_collector_service_name // empty')
OTEL_COLLECTOR_TYPE=$(echo "$INPUT" | jq -r '.otel_collector_type // empty')
OTEL_COLLECTOR_EXECUTABLE=$(echo "$INPUT" | jq -r '.otel_collector_executable // empty')
OTEL_COLLECTOR_INSTALLATION_DIR=$(echo "$INPUT" | jq -r '.otel_collector_installation_dir // empty')
OTEL_COLLECTOR_CONFIG_DIR=$(echo "$INPUT" | jq -r '.otel_collector_config_dir // empty')
OTEL_COLLECTOR_CONFIG_FILE=$(echo "$INPUT" | jq -r '.otel_collector_config_file // empty')
OTEL_COLLECTOR_SERVICE_USER=$(echo "$INPUT" | jq -r '.otel_collector_service_user // empty')
OTEL_COLLECTOR_SERVICE_GROUP=$(echo "$INPUT" | jq -r '.otel_collector_service_group // empty')
OTEL_COLLECTOR_SERVICE_STATEDIRECTORY=$(echo "$INPUT" | jq -r '.otel_collector_service_statedirectory // empty')
OTEL_COLLECTOR_RECEIVERS=$(echo "$INPUT" | jq -r '.otel_collector_receivers // empty')
OTEL_COLLECTOR_EXPORTERS=$(echo "$INPUT" | jq -r '.otel_collector_exporters // empty')
OTEL_COLLECTOR_PROCESSORS=$(echo "$INPUT" | jq -r '.otel_collector_processors // empty')
OTEL_COLLECTOR_EXTENSIONS=$(echo "$INPUT" | jq -r '.otel_collector_extensions // empty')
OTEL_COLLECTOR_SERVICE=$(echo "$INPUT" | jq -r '.otel_collector_service // empty')
OTEL_COLLECTOR_CONNECTORS=$(echo "$INPUT" | jq -r '.otel_collector_connectors // empty')

# Build extra-vars string
[ -n "$OTEL_COLLECTOR_VERSION" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_version=$OTEL_COLLECTOR_VERSION"
[ -n "$OTEL_COLLECTOR_BINARY_URL" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_binary_url=$OTEL_COLLECTOR_BINARY_URL"
[ -n "$OTEL_COLLECTOR_LATEST_URL" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_latest_url=$OTEL_COLLECTOR_LATEST_URL"
[ -n "$ARCH_MAPPING" ] && EXTRA_VARS="$EXTRA_VARS arch_mapping=$ARCH_MAPPING"
[ -n "$OTEL_COLLECTOR_ARCH" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_arch=$OTEL_COLLECTOR_ARCH"
[ -n "$OTEL_COLLECTOR_SERVICE_NAME" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_service_name=$OTEL_COLLECTOR_SERVICE_NAME"
[ -n "$OTEL_COLLECTOR_TYPE" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_type=$OTEL_COLLECTOR_TYPE"
[ -n "$OTEL_COLLECTOR_EXECUTABLE" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_executable=$OTEL_COLLECTOR_EXECUTABLE"
[ -n "$OTEL_COLLECTOR_INSTALLATION_DIR" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_installation_dir=$OTEL_COLLECTOR_INSTALLATION_DIR"
[ -n "$OTEL_COLLECTOR_CONFIG_DIR" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_config_dir=$OTEL_COLLECTOR_CONFIG_DIR"
[ -n "$OTEL_COLLECTOR_CONFIG_FILE" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_config_file=$OTEL_COLLECTOR_CONFIG_FILE"
[ -n "$OTEL_COLLECTOR_SERVICE_USER" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_service_user=$OTEL_COLLECTOR_SERVICE_USER"
[ -n "$OTEL_COLLECTOR_SERVICE_GROUP" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_service_group=$OTEL_COLLECTOR_SERVICE_GROUP"
[ -n "$OTEL_COLLECTOR_SERVICE_STATEDIRECTORY" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_service_statedirectory=$OTEL_COLLECTOR_SERVICE_STATEDIRECTORY"
[ -n "$OTEL_COLLECTOR_RECEIVERS" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_receivers=$OTEL_COLLECTOR_RECEIVERS"
[ -n "$OTEL_COLLECTOR_EXPORTERS" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_exporters=$OTEL_COLLECTOR_EXPORTERS"
[ -n "$OTEL_COLLECTOR_PROCESSORS" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_processors=$OTEL_COLLECTOR_PROCESSORS"
[ -n "$OTEL_COLLECTOR_EXTENSIONS" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_extensions=$OTEL_COLLECTOR_EXTENSIONS"
[ -n "$OTEL_COLLECTOR_SERVICE" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_service=$OTEL_COLLECTOR_SERVICE"
[ -n "$OTEL_COLLECTOR_CONNECTORS" ] && EXTRA_VARS="$EXTRA_VARS otel_collector_connectors=$OTEL_COLLECTOR_CONNECTORS"

# Prepare ansible-playbook command with extra-vars
EXTRA_VARS_FLAG=""
[ -n "$EXTRA_VARS" ] && EXTRA_VARS_FLAG="--extra-vars "$EXTRA_VARS""

eval ansible-playbook -i inventory playbook.yml --tags opentelemetry_collector $EXTRA_VARS_FLAG
