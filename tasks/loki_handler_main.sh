#!/bin/bash
# Handler Task: paw_grafana_grafana::loki_handler_main
# Role: loki
# Handler: main

ansible-playbook -i inventory playbook.yml --tags loki_handler_main
