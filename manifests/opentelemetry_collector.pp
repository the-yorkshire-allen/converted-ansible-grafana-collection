# @summary
#   Puppet wrapper for Ansible playbook: opentelemetry_collector.yml
#
# @description
#   This class executes the Ansible playbook 'opentelemetry_collector.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param otel_collector_version
#   Ansible variable 'otel_collector_version' (string)
#   Type: String
#
# @param otel_collector_binary_url
#   Ansible variable 'otel_collector_binary_url' (string)
#   Type: String
#
# @param otel_collector_latest_url
#   Ansible variable 'otel_collector_latest_url' (string)
#   Type: String
#
# @param arch_mapping
#   Ansible variable 'arch_mapping' (dict)
#   Type: Hash
#
# @param otel_collector_arch
#   Ansible variable 'otel_collector_arch' (string)
#   Type: String
#
# @param otel_collector_service_name
#   Ansible variable 'otel_collector_service_name' (string)
#   Type: String
#
# @param otel_collector_type
#   Ansible variable 'otel_collector_type' (string)
#   Type: String
#
# @param otel_collector_executable
#   Ansible variable 'otel_collector_executable' (string)
#   Type: String
#
# @param otel_collector_installation_dir
#   Ansible variable 'otel_collector_installation_dir' (string)
#   Type: String
#
# @param otel_collector_config_dir
#   Ansible variable 'otel_collector_config_dir' (string)
#   Type: String
#
# @param otel_collector_config_file
#   Ansible variable 'otel_collector_config_file' (string)
#   Type: String
#
# @param otel_collector_service_user
#   Ansible variable 'otel_collector_service_user' (string)
#   Type: String
#
# @param otel_collector_service_group
#   Ansible variable 'otel_collector_service_group' (string)
#   Type: String
#
# @param otel_collector_service_statedirectory
#   Ansible variable 'otel_collector_service_statedirectory' (string)
#   Type: String
#
# @param otel_collector_receivers
#   Ansible variable 'otel_collector_receivers' (string)
#   Type: String
#
# @param otel_collector_exporters
#   Ansible variable 'otel_collector_exporters' (string)
#   Type: String
#
# @param otel_collector_processors
#   Ansible variable 'otel_collector_processors' (string)
#   Type: String
#
# @param otel_collector_extensions
#   Ansible variable 'otel_collector_extensions' (string)
#   Type: String
#
# @param otel_collector_service
#   Ansible variable 'otel_collector_service' (string)
#   Type: String
#
# @param otel_collector_connectors
#   Ansible variable 'otel_collector_connectors' (string)
#   Type: String
#
class paw_grafana_grafana::opentelemetry_collector (
  String $otel_collector_version = '0.90.1',
  String $otel_collector_binary_url = undef,
  String $otel_collector_latest_url = 'https://api.github.com/repos/open-telemetry/opentelemetry-collector-releases/releases/latest',
  Hash $arch_mapping = { 'x86_64' => 'amd64', 'aarch64' => 'arm64', 'armv7l' => 'armhf', 'i386' => 'i386', 'ppc64le' => 'ppc64le' },
  String $otel_collector_arch = undef,
  String $otel_collector_service_name = 'otel-collector',
  String $otel_collector_type = 'contrib',
  String $otel_collector_executable = undef,
  String $otel_collector_installation_dir = '/etc/otel-collector',
  String $otel_collector_config_dir = '/etc/otel-collector',
  String $otel_collector_config_file = 'config.yaml',
  String $otel_collector_service_user = 'otel',
  String $otel_collector_service_group = 'otel',
  String $otel_collector_service_statedirectory = 'otel-collector',
  String $otel_collector_receivers = undef,
  String $otel_collector_exporters = undef,
  String $otel_collector_processors = undef,
  String $otel_collector_extensions = undef,
  String $otel_collector_service = undef,
  String $otel_collector_connectors = undef
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'otel_collector_version' => $otel_collector_version,
    'otel_collector_binary_url' => $otel_collector_binary_url,
    'otel_collector_latest_url' => $otel_collector_latest_url,
    'arch_mapping' => $arch_mapping,
    'otel_collector_arch' => $otel_collector_arch,
    'otel_collector_service_name' => $otel_collector_service_name,
    'otel_collector_type' => $otel_collector_type,
    'otel_collector_executable' => $otel_collector_executable,
    'otel_collector_installation_dir' => $otel_collector_installation_dir,
    'otel_collector_config_dir' => $otel_collector_config_dir,
    'otel_collector_config_file' => $otel_collector_config_file,
    'otel_collector_service_user' => $otel_collector_service_user,
    'otel_collector_service_group' => $otel_collector_service_group,
    'otel_collector_service_statedirectory' => $otel_collector_service_statedirectory,
    'otel_collector_receivers' => $otel_collector_receivers,
    'otel_collector_exporters' => $otel_collector_exporters,
    'otel_collector_processors' => $otel_collector_processors,
    'otel_collector_extensions' => $otel_collector_extensions,
    'otel_collector_service' => $otel_collector_service,
    'otel_collector_connectors' => $otel_collector_connectors,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/opentelemetry_collector',
      'playbook'    => 'opentelemetry_collector.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_opentelemetry_collector':
    message => 'Executing Ansible playbook: opentelemetry_collector.yml',
  }
}
