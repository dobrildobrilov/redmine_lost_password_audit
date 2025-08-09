module RedmineLostPasswordAudit; end

Rails.application.config.to_prepare do
  require_dependency 'account_controller'
  require_dependency 'mailer'

  plugin_views_path = File.expand_path('../app/views', __dir__)
  ActionController::Base.prepend_view_path(plugin_views_path)
  Mailer.prepend_view_path(plugin_views_path)

  require_relative 'redmine_lost_password_audit/patches/account_controller_hooks'
  require_relative 'redmine_lost_password_audit/patches/mailer_patch'
end

