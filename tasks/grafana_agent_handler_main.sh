#!/bin/bash
# Handler Task: paw_grafana_grafana::grafana_agent_handler_main
# Role: grafana_agent
# Handler: main

ansible-playbook -i inventory playbook.yml --tags grafana_agent_handler_main
