require_dependency 'account_controller'

module RedmineLostPasswordAudit
  module Patches
    module AccountControllerHooks
      def self.included(base)
        base.before_action :rpa_store_request_meta, only: :lost_password
      end

      private

      def rpa_store_request_meta
        Thread.current[:rpa_client_ip]   = request.remote_ip
        Thread.current[:rpa_request_utc] = Time.current.utc
      end
    end
  end
end

unless AccountController.included_modules.include?(RedmineLostPasswordAudit::Patches::AccountControllerHooks)
  AccountController.send(:include, RedmineLostPasswordAudit::Patches::AccountControllerHooks)
end

