# frozen_string_literal: true

require 'spec_helper'

describe 'graphite_service' do
  step_into :graphite_service
  platform 'ubuntu', '24.04'

  recipe do
    graphite_service 'cache'
  end

  it { is_expected.to create_systemd_unit('carbon-cache.service') }
  it { is_expected.to enable_service('carbon-cache') }
  it { is_expected.to start_service('carbon-cache') }

  it 'keeps the original paths and systemd restart timing' do
    settings = chef_run.systemd_unit('carbon-cache.service').content.fetch('Service')
    expect(settings['ExecStart']).to eq('/usr/bin/carbon-cache --config=/opt/graphite/conf/carbon.conf --pidfile=/opt/graphite/storage/carbon-cache.pid --nodaemon start')
    expect(settings['Restart']).to eq('on-abort')
    expect(settings).not_to have_key('RestartSec')
  end

  context 'with a pip-installed cache instance' do
    recipe do
      graphite_service 'cache:a' do
        executable '/opt/graphite/bin/carbon-cache.py'
        config_file '/etc/carbon/carbon.conf'
        pid_file '/run/carbon/cache-a.pid'
        restart_policy 'on-failure'
        restart_delay 5
      end
    end

    it 'uses matching PID paths and the configured recovery settings' do
      settings = chef_run.systemd_unit('carbon-cache-a.service').content.fetch('Service')
      expect(settings['ExecStart']).to eq('/opt/graphite/bin/carbon-cache.py --config=/etc/carbon/carbon.conf --pidfile=/run/carbon/cache-a.pid --instance a --nodaemon start')
      expect(settings).to include('PIDFile' => '/run/carbon/cache-a.pid', 'Restart' => 'on-failure', 'RestartSec' => 5)
    end

    it { is_expected.to enable_service('carbon-cache-a') }
    it { is_expected.to start_service('carbon-cache-a') }
  end

  {
    executable: 'carbon-cache.py',
    config_file: '/etc/config --extra',
    pid_file: 'relative.pid',
    restart_policy: 'sometimes',
    restart_delay: -1,
  }.each do |property, value|
    context "with invalid #{property}" do
      recipe do
        graphite_service 'cache' do
          public_send(property, value)
        end
      end

      it { expect { chef_run }.to raise_error(Chef::Exceptions::ValidationFailed) }
    end
  end
end
