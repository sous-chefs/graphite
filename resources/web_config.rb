# frozen_string_literal: true

provides :graphite_web_config
unified_mode true

property :path, String, name_property: true
property :config, Hash, default: {}
property :owner, String
property :group, String
property :mode, String
property :load_dynamic_settings, [true, false], default: true
property :dynamic_template, String, default: 'local_settings_dynamic.py'

default_action :create

action :create do
  file new_resource.path do
    sensitive true
    backup false
    owner new_resource.owner if new_resource.owner
    group new_resource.group if new_resource.group
    mode new_resource.mode if new_resource.mode
    content graphite_web_config_content
    action :create
  end
end

action :delete do
  file new_resource.path do
    sensitive true
    backup false
    action :delete
  end
end

action_class do
  include GraphiteCookbook::Helpers

  def graphite_web_config_content
    graphite_header +
      ChefGraphite::PythonWriter.new(new_resource.config, upcase_root_keys: true).to_s +
      optimistic_loader_code
  end

  def optimistic_loader_code
    return '' unless new_resource.load_dynamic_settings

    name = ::File.basename(new_resource.dynamic_template, '.py')
    raise ArgumentError, 'Expected a Python module name' unless name.match?(/\A[A-Za-z_]\w*\z/)

    <<~PYTHON

      try:
        from graphite.#{name} import *
      except ModuleNotFoundError as error:
        if error.name != 'graphite.#{name}':
          raise
    PYTHON
  end
end
