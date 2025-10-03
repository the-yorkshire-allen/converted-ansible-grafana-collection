# @summary
#   Puppet wrapper for Ansible playbook: promtail.yml
#
# @description
#   This class executes the Ansible playbook 'promtail.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param promtail_version
#   Ansible variable 'promtail_version' (string)
#   Type: String
#
# @param promtail_uninstall
#   Ansible variable 'promtail_uninstall' (boolean)
#   Type: Boolean
#
# @param promtail_http_listen_port
#   Ansible variable 'promtail_http_listen_port' (integer)
#   Type: Integer
#
# @param promtail_http_listen_address
#   Ansible variable 'promtail_http_listen_address' (string)
#   Type: String
#
# @param promtail_expose_port
#   Ansible variable 'promtail_expose_port' (boolean)
#   Type: Boolean
#
# @param promtail_positions_path
#   Ansible variable 'promtail_positions_path' (string)
#   Type: String
#
# @param promtail_runtime_mode
#   Ansible variable 'promtail_runtime_mode' (string)
#   Type: String
#
# @param promtail_extra_flags
#   Ansible variable 'promtail_extra_flags' (list)
#   Type: Array
#
# @param promtail_user_append_groups
#   Ansible variable 'promtail_user_append_groups' (list)
#   Type: Array
#
# @param promtail_download_url_rpm
#   Ansible variable 'promtail_download_url_rpm' (string)
#   Type: String
#
# @param promtail_download_url_deb
#   Ansible variable 'promtail_download_url_deb' (string)
#   Type: String
#
# @param promtail_server
#   Ansible variable 'promtail_server' (dict)
#   Type: Hash
#
# @param promtail_positions
#   Ansible variable 'promtail_positions' (dict)
#   Type: Hash
#
# @param promtail_clients
#   Ansible variable 'promtail_clients' (list)
#   Type: Array
#
# @param promtail_scrape_configs
#   Ansible variable 'promtail_scrape_configs' (list)
#   Type: Array
#
class paw_grafana_grafana::promtail (
  String $promtail_version = 'latest',
  Boolean $promtail_uninstall = false,
  Integer $promtail_http_listen_port = 9080,
  String $promtail_http_listen_address = '0.0.0.0',
  Boolean $promtail_expose_port = false,
  String $promtail_positions_path = '/var/lib/promtail',
  String $promtail_runtime_mode = 'acl',
  Array $promtail_extra_flags = [],
  Array $promtail_user_append_groups = ['systemd-journal'],
  String $promtail_download_url_rpm = undef,
  String $promtail_download_url_deb = undef,
  Hash $promtail_server = { 'http_listen_port' => 'ANSIBLE_TEMPLATE', 'http_listen_address' => 'ANSIBLE_TEMPLATE' },
  Hash $promtail_positions = { 'filename' => 'ANSIBLE_TEMPLATE' },
  Array $promtail_clients = [],
  Array $promtail_scrape_configs = []
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'promtail_version' => $promtail_version,
    'promtail_uninstall' => $promtail_uninstall,
    'promtail_http_listen_port' => $promtail_http_listen_port,
    'promtail_http_listen_address' => $promtail_http_listen_address,
    'promtail_expose_port' => $promtail_expose_port,
    'promtail_positions_path' => $promtail_positions_path,
    'promtail_runtime_mode' => $promtail_runtime_mode,
    'promtail_extra_flags' => $promtail_extra_flags,
    'promtail_user_append_groups' => $promtail_user_append_groups,
    'promtail_download_url_rpm' => $promtail_download_url_rpm,
    'promtail_download_url_deb' => $promtail_download_url_deb,
    'promtail_server' => $promtail_server,
    'promtail_positions' => $promtail_positions,
    'promtail_clients' => $promtail_clients,
    'promtail_scrape_configs' => $promtail_scrape_configs,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/promtail',
      'playbook'    => 'promtail.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_promtail':
    message => 'Executing Ansible playbook: promtail.yml',
  }
}
