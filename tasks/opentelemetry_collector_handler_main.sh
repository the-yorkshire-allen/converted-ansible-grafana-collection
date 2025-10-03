#!/bin/bash
# Handler Task: paw_grafana_grafana::opentelemetry_collector_handler_main
# Role: opentelemetry_collector
# Handler: main

ansible-playbook -i inventory playbook.yml --tags opentelemetry_collector_handler_main
