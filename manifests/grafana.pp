# @summary
#   Puppet wrapper for Ansible playbook: grafana.yml
#
# @description
#   This class executes the Ansible playbook 'grafana.yml'
#   using Puppet's deferred execution. All parameters are looked up from Hiera.
#
# @param distrovars
#   Ansible variable 'distrovars' (string)
#   Type: String
#
# @param params
#   Ansible variable 'params' (dict)
#   Type: Hash
#
# @param grafana_version
#   Ansible variable 'grafana_version' (string)
#   Type: String
#
# @param grafana_manage_repo
#   Ansible variable 'grafana_manage_repo' (boolean)
#   Type: Boolean
#
# @param grafana_yum_repo
#   Ansible variable 'grafana_yum_repo' (string)
#   Type: String
#
# @param grafana_yum_key
#   Ansible variable 'grafana_yum_key' (string)
#   Type: String
#
# @param grafana_rhsm_subscription
#   Ansible variable 'grafana_rhsm_subscription' (string)
#   Type: String
#
# @param grafana_rhsm_repo
#   Ansible variable 'grafana_rhsm_repo' (string)
#   Type: String
#
# @param grafana_apt_release_channel
#   Ansible variable 'grafana_apt_release_channel' (string)
#   Type: String
#
# @param grafana_apt_arch
#   Ansible variable 'grafana_apt_arch' (string)
#   Type: String
#
# @param grafana_apt_repo
#   Ansible variable 'grafana_apt_repo' (string)
#   Type: String
#
# @param grafana_apt_key
#   Ansible variable 'grafana_apt_key' (string)
#   Type: String
#
# @param grafana_use_provisioning
#   Ansible variable 'grafana_use_provisioning' (boolean)
#   Type: Boolean
#
# @param grafana_provisioning_synced
#   Ansible variable 'grafana_provisioning_synced' (boolean)
#   Type: Boolean
#
# @param grafana_provisioning_dashboards_from_file_structure
#   Ansible variable 'grafana_provisioning_dashboards_from_file_structure' (boolean)
#   Type: Boolean
#
# @param grafana_cap_net_bind_service
#   Ansible variable 'grafana_cap_net_bind_service' (boolean)
#   Type: Boolean
#
# @param grafana_ini_default
#   Ansible variable 'grafana_ini_default' (dict)
#   Type: Hash
#
# @param grafana_api_url
#   Ansible variable 'grafana_api_url' (string)
#   Type: String
#
# @param grafana_ldap
#   Ansible variable 'grafana_ldap' (dict)
#   Type: Hash
#
# @param grafana_plugins
#   Ansible variable 'grafana_plugins' (list)
#   Type: Array
#
# @param grafana_dashboards
#   Ansible variable 'grafana_dashboards' (list)
#   Type: Array
#
# @param grafana_dashboards_dir
#   Ansible variable 'grafana_dashboards_dir' (string)
#   Type: String
#
# @param grafana_alert_notifications
#   Ansible variable 'grafana_alert_notifications' (list)
#   Type: Array
#
# @param grafana_alert_resources
#   Ansible variable 'grafana_alert_resources' (dict)
#   Type: Hash
#
# @param grafana_datasources
#   Ansible variable 'grafana_datasources' (list)
#   Type: Array
#
# @param grafana_api_keys
#   Ansible variable 'grafana_api_keys' (list)
#   Type: Array
#
# @param grafana_api_keys_dir
#   Ansible variable 'grafana_api_keys_dir' (string)
#   Type: String
#
# @param grafana_environment
#   Ansible variable 'grafana_environment' (dict)
#   Type: Hash
#
class paw_grafana_grafana::grafana (
  String $distrovars = undef,
  Hash $params = { 'skip' => true, 'files' => ['ANSIBLE_TEMPLATE', 'ANSIBLE_TEMPLATE', 'ANSIBLE_TEMPLATE', 'ANSIBLE_TEMPLATE', 'ANSIBLE_TEMPLATE'], 'paths' => ['vars/distro'] },
  String $grafana_version = 'latest',
  Boolean $grafana_manage_repo = true,
  String $grafana_yum_repo = 'https://packages.grafana.com/oss/rpm',
  String $grafana_yum_key = 'https://packages.grafana.com/gpg.key',
  String $grafana_rhsm_subscription = undef,
  String $grafana_rhsm_repo = undef,
  String $grafana_apt_release_channel = 'stable',
  String $grafana_apt_arch = undef,
  String $grafana_apt_repo = undef,
  String $grafana_apt_key = 'https://apt.grafana.com/gpg.key',
  Boolean $grafana_use_provisioning = true,
  Boolean $grafana_provisioning_synced = false,
  Boolean $grafana_provisioning_dashboards_from_file_structure = false,
  Boolean $grafana_cap_net_bind_service = false,
  Hash $grafana_ini_default = { 'instance_name' => 'ANSIBLE_TEMPLATE', 'paths' => { 'logs' => '/var/log/grafana', 'data' => '/var/lib/grafana' }, 'server' => { 'http_addr' => '0.0.0.0', 'http_port' => 3000, 'domain' => 'ANSIBLE_TEMPLATE', 'protocol' => 'http', 'enforce_domain' => false, 'socket' => '', 'cert_key' => '', 'cert_file' => '', 'enable_gzip' => false, 'static_root_path' => 'public', 'router_logging' => false, 'serve_from_sub_path' => false }, 'security' => { 'admin_user' => 'admin', 'admin_password' => '' }, 'database' => { 'type' => 'sqlite3' }, 'users' => { 'allow_sign_up' => false, 'auto_assign_org_role' => 'Viewer', 'default_theme' => 'dark' }, 'auth' => {} },
  String $grafana_api_url = undef,
  Hash $grafana_ldap = {},
  Array $grafana_plugins = [],
  Array $grafana_dashboards = [],
  String $grafana_dashboards_dir = 'dashboards',
  Array $grafana_alert_notifications = [],
  Hash $grafana_alert_resources = {},
  Array $grafana_datasources = [],
  Array $grafana_api_keys = [],
  String $grafana_api_keys_dir = undef,
  Hash $grafana_environment = {}
) {
  # Construct variables hash for Ansible
  $ansible_vars = {
    'distrovars' => $distrovars,
    'params' => $params,
    'grafana_version' => $grafana_version,
    'grafana_manage_repo' => $grafana_manage_repo,
    'grafana_yum_repo' => $grafana_yum_repo,
    'grafana_yum_key' => $grafana_yum_key,
    'grafana_rhsm_subscription' => $grafana_rhsm_subscription,
    'grafana_rhsm_repo' => $grafana_rhsm_repo,
    'grafana_apt_release_channel' => $grafana_apt_release_channel,
    'grafana_apt_arch' => $grafana_apt_arch,
    'grafana_apt_repo' => $grafana_apt_repo,
    'grafana_apt_key' => $grafana_apt_key,
    'grafana_use_provisioning' => $grafana_use_provisioning,
    'grafana_provisioning_synced' => $grafana_provisioning_synced,
    'grafana_provisioning_dashboards_from_file_structure' => $grafana_provisioning_dashboards_from_file_structure,
    'grafana_cap_net_bind_service' => $grafana_cap_net_bind_service,
    'grafana_ini_default' => $grafana_ini_default,
    'grafana_api_url' => $grafana_api_url,
    'grafana_ldap' => $grafana_ldap,
    'grafana_plugins' => $grafana_plugins,
    'grafana_dashboards' => $grafana_dashboards,
    'grafana_dashboards_dir' => $grafana_dashboards_dir,
    'grafana_alert_notifications' => $grafana_alert_notifications,
    'grafana_alert_resources' => $grafana_alert_resources,
    'grafana_datasources' => $grafana_datasources,
    'grafana_api_keys' => $grafana_api_keys,
    'grafana_api_keys_dir' => $grafana_api_keys_dir,
    'grafana_environment' => $grafana_environment,
  }

# Execute Ansible playbook via deferred function
  $result = Deferred('puppet_ansible_executor::execute_playbook', {
      'module_path' => '${module_path}/lib/puppet_x/ansible_modules/grafana',
      'playbook'    => 'grafana.yml',
      'variables'   => $ansible_vars,
      'inventory'   => lookup('paw_grafana_grafana::inventory_file', { 'default_value' => '/etc/puppet/ansible_inventory' }),
  })

# Notify on execution
  notify { 'ansible_execution_grafana':
    message => 'Executing Ansible playbook: grafana.yml',
  }
}
