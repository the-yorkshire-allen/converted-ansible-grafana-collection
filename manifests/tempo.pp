# @summary
#   Puppet wrapper for Ansible playbook: tempo.yml
#
# @description
#   This class executes the Ansible playbook 'tempo.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param tempo_version
#   Ansible variable 'tempo_version' (string)
#   Type: String
#
# @param tempo_uninstall
#   Ansible variable 'tempo_uninstall' (boolean)
#   Type: Boolean
#
# @param __tempo_arch
#   Ansible variable '__tempo_arch' (string)
#   Type: String
#
# @param tempo_download_url_rpm
#   Ansible variable 'tempo_download_url_rpm' (string)
#   Type: String
#
# @param tempo_download_url_deb
#   Ansible variable 'tempo_download_url_deb' (string)
#   Type: String
#
# @param tempo_working_path
#   Ansible variable 'tempo_working_path' (string)
#   Type: String
#
# @param tempo_http_listen_port
#   Ansible variable 'tempo_http_listen_port' (integer)
#   Type: Integer
#
# @param tempo_http_listen_address
#   Ansible variable 'tempo_http_listen_address' (string)
#   Type: String
#
# @param tempo_log_level
#   Ansible variable 'tempo_log_level' (string)
#   Type: String
#
# @param tempo_report_usage
#   Ansible variable 'tempo_report_usage' (boolean)
#   Type: Boolean
#
# @param tempo_multitenancy_enabled
#   Ansible variable 'tempo_multitenancy_enabled' (boolean)
#   Type: Boolean
#
# @param tempo_server
#   Ansible variable 'tempo_server' (dict)
#   Type: Hash
#
# @param tempo_query_frontend
#   Ansible variable 'tempo_query_frontend' (dict)
#   Type: Hash
#
# @param tempo_distributor
#   Ansible variable 'tempo_distributor' (dict)
#   Type: Hash
#
# @param tempo_metrics_generator
#   Ansible variable 'tempo_metrics_generator' (dict)
#   Type: Hash
#
# @param tempo_storage
#   Ansible variable 'tempo_storage' (dict)
#   Type: Hash
#
# @param tempo_overrides
#   Ansible variable 'tempo_overrides' (dict)
#   Type: Hash
#
# @param __tempo_arch_map
#   Ansible variable '__tempo_arch_map' (dict)
#   Type: Hash
#
class paw_grafana_grafana::tempo (
  String $tempo_version = 'latest',
  Boolean $tempo_uninstall = false,
  String $__tempo_arch = undef,
  String $tempo_download_url_rpm = undef,
  String $tempo_download_url_deb = undef,
  String $tempo_working_path = '/var/lib/tempo',
  Integer $tempo_http_listen_port = 3200,
  String $tempo_http_listen_address = '0.0.0.0',
  String $tempo_log_level = 'warn',
  Boolean $tempo_report_usage = true,
  Boolean $tempo_multitenancy_enabled = false,
  Hash $tempo_server = { 'http_listen_port' => 'ANSIBLE_TEMPLATE', 'http_listen_address' => 'ANSIBLE_TEMPLATE', 'log_level' => 'ANSIBLE_TEMPLATE' },
  Hash $tempo_query_frontend = { 'search' => { 'duration_slo' => '5s', 'throughput_bytes_slo' => '1073741824.0', 'metadata_slo' => { 'duration_slo' => '5s', 'throughput_bytes_slo' => '1073741824.0' } }, 'trace_by_id' => { 'duration_slo' => '5s' } },
  Hash $tempo_distributor = { 'receivers' => { 'otlp' => { 'protocols' => { 'grpc' => { 'endpoint' => 'ANSIBLE_TEMPLATE' } } } } },
  Hash $tempo_metrics_generator = { 'registry' => { 'external_labels' => { 'source' => 'tempo', 'cluster' => 'docker-compose' } }, 'storage' => { 'path' => 'ANSIBLE_TEMPLATE', 'remote_write' => [{ 'url' => 'http://prometheus:9090/api/v1/write', 'send_exemplars' => true }] }, 'traces_storage' => { 'path' => 'ANSIBLE_TEMPLATE' } },
  Hash $tempo_storage = { 'trace' => { 'backend' => 'local', 'wal' => { 'path' => 'ANSIBLE_TEMPLATE' }, 'local' => { 'path' => 'ANSIBLE_TEMPLATE' } } },
  Hash $tempo_overrides = { 'defaults' => { 'metrics_generator' => { 'processors' => ['service-graphs', 'span-metrics', 'local-blocks'], 'generate_native_histograms' => 'both' } } },
  Hash $__tempo_arch_map = { 'x86_64' => 'amd64', 'armv6l' => 'arm', 'armv7l' => 'arm', 'aarch64' => 'arm64' }
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'tempo_version' => $tempo_version,
    'tempo_uninstall' => $tempo_uninstall,
    '__tempo_arch' => $__tempo_arch,
    'tempo_download_url_rpm' => $tempo_download_url_rpm,
    'tempo_download_url_deb' => $tempo_download_url_deb,
    'tempo_working_path' => $tempo_working_path,
    'tempo_http_listen_port' => $tempo_http_listen_port,
    'tempo_http_listen_address' => $tempo_http_listen_address,
    'tempo_log_level' => $tempo_log_level,
    'tempo_report_usage' => $tempo_report_usage,
    'tempo_multitenancy_enabled' => $tempo_multitenancy_enabled,
    'tempo_server' => $tempo_server,
    'tempo_query_frontend' => $tempo_query_frontend,
    'tempo_distributor' => $tempo_distributor,
    'tempo_metrics_generator' => $tempo_metrics_generator,
    'tempo_storage' => $tempo_storage,
    'tempo_overrides' => $tempo_overrides,
    '__tempo_arch_map' => $__tempo_arch_map,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/tempo',
      'playbook'    => 'tempo.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_tempo':
    message => 'Executing Ansible playbook: tempo.yml',
  }
}
