# @summary
#   Puppet wrapper for Ansible playbook: alloy.yml
#
# @description
#   This class executes the Ansible playbook 'alloy.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param alloy_version
#   Ansible variable 'alloy_version' (string)
#   Type: String
#
# @param alloy_uninstall
#   Ansible variable 'alloy_uninstall' (boolean)
#   Type: Boolean
#
# @param alloy_expose_port
#   Ansible variable 'alloy_expose_port' (boolean)
#   Type: Boolean
#
# @param alloy_github_api_url
#   Ansible variable 'alloy_github_api_url' (string)
#   Type: String
#
# @param alloy_download_url_rpm
#   Ansible variable 'alloy_download_url_rpm' (string)
#   Type: String
#
# @param alloy_download_url_deb
#   Ansible variable 'alloy_download_url_deb' (string)
#   Type: String
#
# @param alloy_readiness_check_use_https
#   Ansible variable 'alloy_readiness_check_use_https' (boolean)
#   Type: Boolean
#
# @param alloy_readiness_check_use_proxy
#   Ansible variable 'alloy_readiness_check_use_proxy' (boolean)
#   Type: Boolean
#
# @param alloy_user_groups
#   Ansible variable 'alloy_user_groups' (list)
#   Type: Array
#
# @param alloy_env_file_vars
#   Ansible variable 'alloy_env_file_vars' (dict)
#   Type: Hash
#
# @param alloy_systemd_override
#   Ansible variable 'alloy_systemd_override' (dict)
#   Type: Hash
#
# @param alloy_config
#   Ansible variable 'alloy_config' (dict)
#   Type: Hash
#
# @param __alloy_server_http_listen_address
#   Ansible variable '__alloy_server_http_listen_address' (string)
#   Type: String
#
# @param __alloy_server_http_listen_port
#   Ansible variable '__alloy_server_http_listen_port' (integer)
#   Type: Integer
#
# @param __alloy_arch_map
#   Ansible variable '__alloy_arch_map' (dict)
#   Type: Hash
#
# @param __alloy_arch
#   Ansible variable '__alloy_arch' (string)
#   Type: String
#
class paw_grafana_grafana::alloy (
  String $alloy_version = 'latest',
  Boolean $alloy_uninstall = false,
  Boolean $alloy_expose_port = false,
  String $alloy_github_api_url = 'https://api.github.com/repos/grafana/alloy/releases/latest',
  String $alloy_download_url_rpm = undef,
  String $alloy_download_url_deb = undef,
  Boolean $alloy_readiness_check_use_https = false,
  Boolean $alloy_readiness_check_use_proxy = true,
  Array $alloy_user_groups = [],
  Hash $alloy_env_file_vars = {},
  Hash $alloy_systemd_override = {},
  Hash $alloy_config = {},
  String $__alloy_server_http_listen_address = '127.0.0.1',
  Integer $__alloy_server_http_listen_port = 12345,
  Hash $__alloy_arch_map = { 'x86_64' => 'amd64', 'armv6l' => 'arm', 'armv7l' => 'arm', 'aarch64' => 'arm64' },
  String $__alloy_arch = undef
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'alloy_version' => $alloy_version,
    'alloy_uninstall' => $alloy_uninstall,
    'alloy_expose_port' => $alloy_expose_port,
    'alloy_github_api_url' => $alloy_github_api_url,
    'alloy_download_url_rpm' => $alloy_download_url_rpm,
    'alloy_download_url_deb' => $alloy_download_url_deb,
    'alloy_readiness_check_use_https' => $alloy_readiness_check_use_https,
    'alloy_readiness_check_use_proxy' => $alloy_readiness_check_use_proxy,
    'alloy_user_groups' => $alloy_user_groups,
    'alloy_env_file_vars' => $alloy_env_file_vars,
    'alloy_systemd_override' => $alloy_systemd_override,
    'alloy_config' => $alloy_config,
    '__alloy_server_http_listen_address' => $__alloy_server_http_listen_address,
    '__alloy_server_http_listen_port' => $__alloy_server_http_listen_port,
    '__alloy_arch_map' => $__alloy_arch_map,
    '__alloy_arch' => $__alloy_arch,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/alloy',
      'playbook'    => 'alloy.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_alloy':
    message => 'Executing Ansible playbook: alloy.yml',
  }
}
