#!/bin/bash
# Task: paw_grafana_grafana::grafana_agent
# Executes Ansible role: grafana_agent

ansible-playbook -i inventory playbook.yml --tags grafana_agent
