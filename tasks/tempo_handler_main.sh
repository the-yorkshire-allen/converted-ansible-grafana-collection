#!/bin/bash
# Handler Task: paw_grafana_grafana::tempo_handler_main
# Role: tempo
# Handler: main

ansible-playbook -i inventory playbook.yml --tags tempo_handler_main
