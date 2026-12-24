# frozen_string_literal: true

provides :graphite_service
unified_mode true

use '_partial/_paths'

property :service, String, name_property: true
property :debug, [true, false], default: false
property :limit_nofile, Integer, default: 1024
property :bin_dir, String, default: '/usr/bin'

property :executable, String, regex: %r{\A/[\w./+-]+\z}
property :config_file, String, regex: %r{\A/[\w./+-]+\z}, default: lazy { "#{base_dir}/conf/carbon.conf" }
property :pid_file, String, regex: %r{\A/[\w./+-]+\z}
property :restart_policy, String, equal_to: %w(no on-success on-failure on-abnormal on-abort on-watchdog always), default: 'on-abort'
property :restart_delay, Integer, callbacks: { 'must be non-negative' => ->(seconds) { seconds >= 0 } }

default_action %i(create enable start)

action :create do
  systemd_unit "#{service_name}.service" do
    content service_unit_content
    action :create
  end
end

action :enable do
  service service_name do
    supports status: true
    action :enable
  end
end

action :start do
  service service_name do
    supports status: true
    action :start
  end
end

action :disable do
  service service_name do
    supports status: true
    action :disable
  end
end

action :stop do
  service service_name do
    supports status: true
    action :stop
  end
end

action :restart do
  service service_name do
    supports status: true
    action :restart
  end
end

action :reload do
  service service_name do
    supports status: true
    action :reload
  end
end

action :delete do
  service service_name do
    supports status: true
    action %i(stop disable)
  end

  systemd_unit "#{service_name}.service" do
    action :delete
  end
end

action_class do
  def service_unit_content
    executable = new_resource.executable || "#{new_resource.bin_dir}/carbon-#{carbon_type}"
    pid_file = new_resource.pid_file || "#{new_resource.storage_dir}/#{service_name}.pid"
    unit = {
      'Unit' => {
        'Description' => "Graphite Carbon #{carbon_type} #{carbon_instance}",
        'After' => 'network.target',
      },
      'Service' => {
        'Type' => 'simple',
        'ExecStart' => "#{executable} --config=#{new_resource.config_file} --pidfile=#{pid_file} #{exec_attrs}",
        'User' => new_resource.user,
        'Group' => new_resource.group,
        'Restart' => new_resource.restart_policy,
        'LimitNOFILE' => new_resource.limit_nofile,
        'PIDFile' => pid_file,
      },
      'Install' => { 'WantedBy' => 'multi-user.target' },
    }
    unit['Service']['RestartSec'] = new_resource.restart_delay if new_resource.restart_delay
    unit
  end

  def exec_attrs
    attrs = carbon_instance ? ["--instance #{carbon_instance}"] : []
    attrs << (new_resource.debug ? '--debug' : '--nodaemon')
    attrs << 'start'
    attrs.join(' ')
  end

  def service_name
    'carbon-' + new_resource.service.tr(':', '-')
  end

  def carbon_type
    new_resource.service.split(':').first
  end

  def carbon_instance
    new_resource.service.split(':')[1]
  end
end
