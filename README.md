# paw_grafana_grafana

Puppet module generated from Ansible collection: **grafana.grafana**

## Description

Ansible collection to manage Grafana resources

## Collection Information

- **Namespace:** grafana
- **Collection Name:** grafana
- **Version:** 6.0.4
- **License:** ["GPL-3.0-or-later"]
- **Repository:** https://github.com/grafana/grafana-ansible-collection

## Roles Included

This module includes the following roles from the collection:

- **alloy**
  - Class: `paw_grafana_grafana::alloy`
  - Task: `paw_grafana_grafana::alloy`

- **grafana**
  - Class: `paw_grafana_grafana::grafana`
  - Task: `paw_grafana_grafana::grafana`

- **grafana_agent**
  - Class: `paw_grafana_grafana::grafana_agent`
  - Task: `paw_grafana_grafana::grafana_agent`

- **loki**
  - Class: `paw_grafana_grafana::loki`
  - Task: `paw_grafana_grafana::loki`

- **mimir**
  - Class: `paw_grafana_grafana::mimir`
  - Task: `paw_grafana_grafana::mimir`

- **opentelemetry_collector**
  - Class: `paw_grafana_grafana::opentelemetry_collector`
  - Task: `paw_grafana_grafana::opentelemetry_collector`

- **promtail**
  - Class: `paw_grafana_grafana::promtail`
  - Task: `paw_grafana_grafana::promtail`

- **tempo**
  - Class: `paw_grafana_grafana::tempo`
  - Task: `paw_grafana_grafana::tempo`


## Tags

grafana, observability, monitoring


## Collection Dependencies

- community.general: >=8.2.0
- community.grafana: >=1.5.4
- ansible.posix: >=1.5.4

## Usage

### Using Classes

Include a role as a Puppet class:

```puppet
include paw_grafana_grafana::alloy
```

### Using Tasks

Execute a role as a Puppet task:

```bash
puppet task run paw_grafana_grafana::alloy
```

## Generated from Collection

This Puppet module was automatically generated from the Ansible collection **grafana.grafana**.

The original Ansible roles are preserved in `lib/puppet_x/ansible_modules/grafana_grafana/roles/`.

