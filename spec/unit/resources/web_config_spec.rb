# frozen_string_literal: true

require 'spec_helper'

describe 'graphite_web_config' do
  step_into :graphite_web_config
  platform 'ubuntu', '24.04'

  recipe do
    graphite_web_config '/opt/graphite/webapp/graphite/local_settings.py' do
      config(secret_key: 'secret', time_zone: 'UTC')
    end
  end

  it { is_expected.to create_file('/opt/graphite/webapp/graphite/local_settings.py') }
  it { is_expected.to render_file('/opt/graphite/webapp/graphite/local_settings.py').with_content(/SECRET_KEY = 'secret'/) }

  it 'protects file contents and surfaces missing dependencies' do
    settings = chef_run.file('/opt/graphite/webapp/graphite/local_settings.py')
    expect(settings.sensitive).to be true
    expect(settings.backup).to be false
    expect(settings.content).to include("if error.name != 'graphite.local_settings_dynamic':", 'raise')
  end

  context 'with standalone settings' do
    recipe do
      graphite_web_config '/etc/graphite/local_settings.py' do
        owner 'root'
        group 'graphite'
        mode '0640'
        load_dynamic_settings false
        config(debug: false)
      end
    end

    it 'restricts file access and omits the dynamic import' do
      expect(chef_run).to create_file('/etc/graphite/local_settings.py').with(owner: 'root', group: 'graphite', mode: '0640')
      expect(chef_run.file('/etc/graphite/local_settings.py').content).not_to include('import')
    end
  end

  context 'when deleting settings' do
    recipe do
      graphite_web_config '/etc/graphite/local_settings.py' do
        action :delete
      end
    end

    it { is_expected.to delete_file('/etc/graphite/local_settings.py').with(sensitive: true, backup: false) }
  end

  context 'with a malformed module name' do
    recipe do
      graphite_web_config '/etc/graphite/local_settings.py' do
        dynamic_template 'bad name.py'
      end
    end

    it { expect { chef_run }.to raise_error(ArgumentError, /Python module name/) }
  end
end
