#!/bin/bash
# Handler Task: paw_grafana_grafana::alloy_handler_main
# Role: alloy
# Handler: main

ansible-playbook -i inventory playbook.yml --tags alloy_handler_main
