require_relative 'lib/redmine_lost_password_audit'

Redmine::Plugin.register :redmine_lost_password_audit do
  name        'Redmine Lost Password Audit'
  author      'Dobril Dobrilov'
  url         'https://github.com/dobrildobrilov/redmine_lost_password_audit.git'
  description 'Adds IP and date/time to lost_password emails'
  version     '1.0.0'
  requires_redmine version_or_higher: '6.0.0'
end

