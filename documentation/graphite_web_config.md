# graphite_web_config

Writes Graphite web Python settings. String values, including nested credentials, are escaped as Python literals. Top-level keys must be valid setting names.

Chef suppresses file diffs and skips file backups on create and delete. Existing backup copies remain on disk. Set owner, group and mode together to limit access to the service account.

The optional import ignores only a missing settings module. Missing dependencies inside that module now surface at startup.

## Actions

| Action | Description |
|--------|-------------|
| `:create` | Writes the settings file (default) |
| `:delete` | Removes the settings file |

## Properties

| Property | Type | Default | Description |
|----------|------|---------|-------------|
| `path` | String | name property | Settings file path |
| `config` | Hash | `{}` | Python settings |
| owner | String | unmanaged | File owner |
| group | String | unmanaged | File group |
| mode | String | unmanaged | File permissions |
| load_dynamic_settings | Boolean | true | Set to false to omit the optional Python import |
| `dynamic_template` | String | `'local_settings_dynamic.py'` | Optional import file |

## Examples

```ruby
graphite_web_config '/opt/graphite/webapp/graphite/local_settings.py' do
  owner 'root'
  group 'graphite'
  mode '0640'
  load_dynamic_settings false
  config(time_zone: 'UTC')
end
```
