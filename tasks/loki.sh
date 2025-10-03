#!/bin/bash
# Task: paw_grafana_grafana::loki
# Executes Ansible role: loki

ansible-playbook -i inventory playbook.yml --tags loki
