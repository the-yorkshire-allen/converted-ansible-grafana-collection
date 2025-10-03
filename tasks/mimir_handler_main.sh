#!/bin/bash
# Handler Task: paw_grafana_grafana::mimir_handler_main
# Role: mimir
# Handler: main

ansible-playbook -i inventory playbook.yml --tags mimir_handler_main
