# Changelog

All notable changes to this project will be documented in this file.

Standardise files with files in sous-chefs/repo-management
Standardise files with files in sous-chefs/repo-management

## [3.1.0](https://github.com/sous-chefs/graphite/compare/v3.0.0...v3.1.0) (2026-12-24)


### Features

* configure Carbon instance paths and systemd restart behaviour ([#429](https://github.com/sous-chefs/graphite/issues/429)) ([2652170](https://github.com/sous-chefs/graphite/commit/26521706abb58204e68a512db6589ecd7aa90886))
* support packaged uWSGI and optional Carbon reporting ([#427](https://github.com/sous-chefs/graphite/issues/427)) ([bdef7ae](https://github.com/sous-chefs/graphite/commit/bdef7aedd8d8e5062bcdc99ee1bcebd46dd3a7be))


### Bug Fixes

* protect Graphite web settings and preserve Python string values ([#428](https://github.com/sous-chefs/graphite/issues/428)) ([dda36ac](https://github.com/sous-chefs/graphite/commit/dda36acb98508c6c9acdae36dd1e24d18019e476))

## [3.0.0](https://github.com/sous-chefs/graphite/compare/v2.0.10...v3.0.0) (2026-05-07)


### ⚠ BREAKING CHANGES

* migrate graphite to custom resources ([#412](https://github.com/sous-chefs/graphite/issues/412))

### Features

* migrate graphite to custom resources ([#412](https://github.com/sous-chefs/graphite/issues/412)) ([301c37f](https://github.com/sous-chefs/graphite/commit/301c37f07b2052057d1b574368d6fc124e5fc1b8))


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#406](https://github.com/sous-chefs/graphite/issues/406)) ([28928ad](https://github.com/sous-chefs/graphite/commit/28928ad9aad096e5b02118778868246cbdfa4acc))
* close block in matchers ([a3b661e](https://github.com/sous-chefs/graphite/commit/a3b661e50cce2fa4081467fab97fc9e1116c6bb3))
* install django/twisted versions override ([#347](https://github.com/sous-chefs/graphite/issues/347)) ([fb4462d](https://github.com/sous-chefs/graphite/commit/fb4462db5e42b1ad1cc98ff8c068c3b4d63fe96d))

## [2.0.10](https://github.com/sous-chefs/graphite/compare/2.0.9...v2.0.10) (2025-10-15)


### Bug Fixes

* **ci:** Update workflows to use release pipeline ([#406](https://github.com/sous-chefs/graphite/issues/406)) ([28928ad](https://github.com/sous-chefs/graphite/commit/28928ad9aad096e5b02118778868246cbdfa4acc))

## 2.0.8 - *2025-06-08*

Standardise files with files in sous-chefs/repo-management

## 2.0.7 - *2024-11-18*

Standardise files with files in sous-chefs/repo-management

Standardise files with files in sous-chefs/repo-management

Standardise files with files in sous-chefs/repo-management

Standardise files with files in sous-chefs/repo-management

Standardise files with files in sous-chefs/repo-management

## 2.0.5 - *2024-05-03*

Standardise files with files in sous-chefs/repo-management

## 2.0.0 - *2023-04-04*

* Standardise files with files in sous-chefs/repo-management
* Stop running broken rspec tests
* Require Chef 15.3+ for unified_mode
  * Require unified_mode for all resources

## 1.3.11 - *2023-04-01*

Standardise files with files in sous-chefs/repo-management

## 1.3.10 - *2023-03-02*

Standardise files with files in sous-chefs/repo-management

## 1.3.9 - *2023-02-20*

Standardise files with files in sous-chefs/repo-management

## 1.3.8 - *2023-02-20*

Remove Delivery

## 1.3.7 - *2023-02-14*

Standardise files with files in sous-chefs/repo-management

## 1.3.5 - *2022-12-11*

Standardise files with files in sous-chefs/repo-management

## 1.3.4 - *2022-02-17*

* Standardise files with files in sous-chefs/repo-management
* Remove delivery folder

## 1.3.3 - *2021-08-30*

* Standardise files with files in sous-chefs/repo-management

## 1.3.1 (2020-09-16)

* resolved cookstyle error: libraries/provider_carbon_conf_accumulator.rb:37:7 refactor: `ChefModernize/ActionMethodInResource`
* resolved cookstyle error: libraries/provider_storage_conf_accumulator.rb:37:7 refactor: `ChefModernize/ActionMethodInResource`
* Fix frozen method error in libraries/chef_graphite_carbon_config_converter.rb
* Cookstyle Bot Auto Corrections with Cookstyle 6.16.8

## 1.3.0 (2020-06-06)

* Fix bug with changing a frozen string in ruby 2.7.0

## 1.2.0 (2020-05-27)

* Fix Django/Twisted overridden version ([#318])

## 1.1.1 - (2020-05-14)

* resolved cookstyle error: libraries/provider_carbon_conf_accumulator.rb:50:83 convention: `Layout/TrailingWhitespace`
* resolved cookstyle error: libraries/provider_carbon_conf_accumulator.rb:50:84 refactor: `ChefModernize/FoodcriticComments`
* resolved cookstyle error: libraries/provider_storage_conf_accumulator.rb:48:83 convention: `Layout/TrailingWhitespace`
* resolved cookstyle error: libraries/provider_storage_conf_accumulator.rb:48:84 refactor: `ChefModernize/FoodcriticComments`
* Migrate to github actions
* Ran linters and addressed issues
* Ran latest cookstyle
* Remove unnecessary actions method in the resources

## [1.1.0] - 2019-09-05

* Fix cookstyle issues
* Should now work with Chef 13, 14 and 15
* Syntax and styling updates
* Compatibility with Chef 13 (.[@oscar123mendoza])

## [1.0.4] - 2016-01-29

### Added

* Adds License and Code of Conduct

### Fixed

* Syntax and styling updates
* Use full Twisted version number
* Manage graphite nofile ulimit
* Fixes carbon source

### Known Issues

* Reordering of Carbon .ini [241](https://github.com/sous-chefs/graphite/issues/241)
* Graphite web timeout when restarting [224](https://github.com/sous-chefs/graphite/issues/224)

## [1.0.2] - 2014-11-18

### Fixed

* README improvements to address resource usage and removal of Apache dependency ([@webframp], [#187])
* restart graphite-web in graphite_example sample recipe ([@obazoud], [#182])
* remove unused `['graphite']['web_server']` attribute ([@obazoud], [#181])

## [1.0.1] - 2014-08-27

### Fixed

* Readme improvements.

## [1.0.0] - 2014-08-27

### Breaking Changes

* Initial release of graphite library style cookbook. Complete rewrite of cookbook to provide reusable resources. Breaks backward compatibility with cookbook version prior 1.0\. ([@webframp], [@fnichol], [@agoddard])

<!-- - The following link definition list is generated by PimpMyChangelog - -->

[#318]: https://github.com/sous-chefs/graphite/issues/318
[#181]: https://github.com/sous-chefs/graphite/issues/181
[#182]: https://github.com/sous-chefs/graphite/issues/182
[#187]: https://github.com/sous-chefs/graphite/issues/187
[@agoddard]: https://github.com/agoddard
[@fnichol]: https://github.com/fnichol
[@obazoud]: https://github.com/obazoud
[@webframp]: https://github.com/webframp
[@oscar123mendoza]: https://github.com/oscar123mendoza
