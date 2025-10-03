#!/bin/bash
# Handler Task: paw_grafana_grafana::promtail_handler_main
# Role: promtail
# Handler: main

ansible-playbook -i inventory playbook.yml --tags promtail_handler_main
