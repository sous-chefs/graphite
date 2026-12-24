# graphite_service

Manages a systemd carbon service instance.

## Actions

| Action | Description |
|--------|-------------|
| `:create` | Creates the systemd unit |
| `:enable` | Enables the service |
| `:start` | Starts the service |
| `:stop` | Stops the service |
| `:disable` | Disables the service |
| `:restart` | Restarts the service |
| `:reload` | Reloads the service |
| `:delete` | Stops, disables, and deletes the unit |

## Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `service` | String | name property | Carbon service name, such as `cache` or `cache:a` |
| `user` | String | `'graphite'` | Service user |
| `group` | String | `'graphite'` | Service group |
| `base_dir` | String | `'/opt/graphite'` | Config directory root |
| `storage_dir` | String | `'/opt/graphite/storage'` | PID/storage directory |
| `debug` | true, false | `false` | Run with debug flag |
| `limit_nofile` | Integer | `1024` | Systemd file descriptor limit |
| `bin_dir` | String | `'/usr/bin'` | Directory containing carbon executables |
| `executable` | String | `<bin_dir>/carbon-<type>` | Absolute path to the Carbon executable, including any .py suffix |
| `config_file` | String | `<base_dir>/conf/carbon.conf` | Absolute path matching graphite_carbon_config |
| `pid_file` | String | `<storage_dir>/<service_name>.pid` | Shared by Carbon and systemd. Use a unique file per instance in a writable directory |
| `restart_policy` | String | `'on-abort'` | Systemd Restart policy |
| `restart_delay` | Integer | systemd default | Seconds to wait before restarting, including zero |

## Examples

```ruby
graphite_service 'cache'

graphite_service 'cache:a' do
  executable '/opt/graphite/bin/carbon-cache.py'
  config_file '/etc/carbon/carbon.conf'
  pid_file '/run/carbon/cache-a.pid'
  restart_policy 'on-failure'
  restart_delay 5
  action %i(create enable start)
end
```

## Testing an instance in a wrapper cookbook

After converging the example above, check the named service in your InSpec profile.

```ruby
describe service('carbon-cache-a') do
  it { should be_enabled }
  it { should be_running }
end
```
