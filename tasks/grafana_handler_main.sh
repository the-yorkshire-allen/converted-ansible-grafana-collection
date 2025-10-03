#!/bin/bash
# Handler Task: paw_grafana_grafana::grafana_handler_main
# Role: grafana
# Handler: main

ansible-playbook -i inventory playbook.yml --tags grafana_handler_main
