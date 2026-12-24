# frozen_string_literal: true

require 'spec_helper'

describe 'graphite_uwsgi' do
  step_into :graphite_uwsgi
  platform 'ubuntu', '24.04'

  recipe do
    graphite_uwsgi 'default' do
      listen_http true
      port 8080
    end
  end

  it { is_expected.to create_systemd_unit('graphite-web.socket') }
  it { is_expected.to create_systemd_unit('graphite-web.service') }
  it { is_expected.to enable_service('graphite-web') }
  it { is_expected.to start_service('graphite-web') }

  let(:command) { chef_run.systemd_unit('graphite-web.service').content.fetch('Service').fetch('ExecStart') }

  it 'keeps the original command defaults' do
    expect(command).to include('/opt/graphite/bin/uwsgi ', '--plugins carbon --carbon 127.0.0.1:2003', '--http :8080', '--wsgi-file /opt/graphite/conf/graphite.wsgi.example')
  end

  context 'with a packaged server without the Carbon plugin' do
    recipe do
      graphite_uwsgi 'default' do
        executable '/usr/bin/uwsgi'
        wsgi_file '/etc/graphite/graphite.wsgi'
        listen_http true
        http_address '127.0.0.1'
        port 8090
        enable_carbon false
      end
    end

    it 'binds locally and runs the selected application without Carbon' do
      expect(command).to start_with('/usr/bin/uwsgi ')
      expect(command).to include('--http 127.0.0.1:8090', '--wsgi-file /etc/graphite/graphite.wsgi')
      expect(command).not_to match(/--plugins|--carbon/)
    end
  end

  context 'with a built-in Carbon plugin' do
    recipe do
      graphite_uwsgi 'default' do
        carbon_plugin ''
      end
    end

    it 'reports metrics without loading a shared object' do
      expect(command).to include('--carbon 127.0.0.1:2003')
      expect(command).not_to match(/--plugins|--http/)
    end
  end

  context 'with a custom plugin location' do
    recipe do
      graphite_uwsgi 'default' do
        carbon_plugin '/usr/lib/uwsgi/carbon_plugin.so'
      end
    end

    it { expect(command).to include('--plugins /usr/lib/uwsgi/carbon_plugin.so') }
  end

  {
    executable: 'relative/uwsgi',
    wsgi_file: '/app.wsgi --extra',
    carbon_plugin: "carbon\nother",
    http_address: '127.0.0.1 --extra',
  }.each do |property, value|
    context "with invalid #{property}" do
      recipe do
        graphite_uwsgi 'default' do
          public_send(property, value)
        end
      end

      it { expect { chef_run }.to raise_error(Chef::Exceptions::ValidationFailed) }
    end
  end
end
