# @summary
#   Puppet wrapper for Ansible playbook: mimir.yml
#
# @description
#   This class executes the Ansible playbook 'mimir.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param mimir_version
#   Ansible variable 'mimir_version' (string)
#   Type: String
#
# @param mimir_uninstall
#   Ansible variable 'mimir_uninstall' (boolean)
#   Type: Boolean
#
# @param __mimir_arch
#   Ansible variable '__mimir_arch' (string)
#   Type: String
#
# @param mimir_download_url_rpm
#   Ansible variable 'mimir_download_url_rpm' (string)
#   Type: String
#
# @param mimir_download_url_deb
#   Ansible variable 'mimir_download_url_deb' (string)
#   Type: String
#
# @param mimir_working_path
#   Ansible variable 'mimir_working_path' (string)
#   Type: String
#
# @param mimir_ruler_alert_path
#   Ansible variable 'mimir_ruler_alert_path' (string)
#   Type: String
#
# @param arch_mapping
#   Ansible variable 'arch_mapping' (dict)
#   Type: Hash
#
# @param mimir_ruler
#   Ansible variable 'mimir_ruler' (dict)
#   Type: Hash
#
# @param mimir_alertmanager
#   Ansible variable 'mimir_alertmanager' (dict)
#   Type: Hash
#
class paw_grafana_grafana::mimir (
  String $mimir_version = 'latest',
  Boolean $mimir_uninstall = false,
  String $__mimir_arch = undef,
  String $mimir_download_url_rpm = undef,
  String $mimir_download_url_deb = undef,
  String $mimir_working_path = '/var/lib/mimir',
  String $mimir_ruler_alert_path = undef,
  Hash $arch_mapping = { 'x86_64' => 'amd64', 'aarch64' => 'arm64', 'armv7l' => 'armhf', 'i386' => 'i386', 'ppc64le' => 'ppc64le' },
  Hash $mimir_ruler = { 'rule_path' => 'ANSIBLE_TEMPLATE', 'alertmanager_url' => 'ANSIBLE_TEMPLATE' },
  Hash $mimir_alertmanager = { 'data_dir' => 'ANSIBLE_TEMPLATE', 'external_url' => 'ANSIBLE_TEMPLATE' }
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'mimir_version' => $mimir_version,
    'mimir_uninstall' => $mimir_uninstall,
    '__mimir_arch' => $__mimir_arch,
    'mimir_download_url_rpm' => $mimir_download_url_rpm,
    'mimir_download_url_deb' => $mimir_download_url_deb,
    'mimir_working_path' => $mimir_working_path,
    'mimir_ruler_alert_path' => $mimir_ruler_alert_path,
    'arch_mapping' => $arch_mapping,
    'mimir_ruler' => $mimir_ruler,
    'mimir_alertmanager' => $mimir_alertmanager,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/mimir',
      'playbook'    => 'mimir.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_mimir':
    message => 'Executing Ansible playbook: mimir.yml',
  }
}
