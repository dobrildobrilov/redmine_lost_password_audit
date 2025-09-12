module RedmineLostPasswordAudit
  module Patches
    module MailerPatch
      def self.prepended(base)
        base.singleton_class.prepend(ClassMethods)
      end

      module ClassMethods
        def deliver_lost_password(user, token, recipient=nil, ip_address=nil, request_time=nil)
          ip_address   ||= Thread.current[:rpa_client_ip]
          request_time ||= Thread.current[:rpa_request_utc]
          lost_password(user, token, recipient, ip_address, request_time).deliver_later
        end

        def deliver_password_updated(user, updater=nil, recipient=nil, ip_address=nil, request_time=nil)
          ip_address   ||= Thread.current[:rpa_client_ip]
          request_time ||= Thread.current[:rpa_request_utc]
          password_updated(user, updater, recipient, ip_address, request_time).deliver_later
        end
      end

      def lost_password(user, token, recipient=nil, ip_address=nil, request_time=nil)
        recipient ||= user.mail
        @token      = token
        @ip_address = ip_address

        tz = (@token&.user&.time_zone.presence || Time.zone)
        t  = (request_time || Time.current).in_time_zone(tz)
        @request_time_str = t.strftime('%d %b %Y %I:%M %p')

        @url = url_for(controller: 'account', action: 'lost_password', token: token.value)
        mail to: recipient, subject: l(:mail_subject_lost_password, Setting.app_title)
      end

      def password_updated(user, updater=nil, recipient=nil, ip_address=nil, request_time=nil)
        recipient   ||= user.mail
        @user        = user
        @updater     = updater
        @ip_address  = ip_address

        tz = (@user&.time_zone.presence || Time.zone)
        t  = (request_time || Time.current).in_time_zone(tz)
        @request_time_str = t.strftime('%d %b %Y %I:%M %p')

        mail to: recipient, subject: l(:mail_subject_password_updated, Setting.app_title)
      end
    end
  end
end

require_dependency 'mailer'
unless Mailer < RedmineLostPasswordAudit::Patches::MailerPatch
  Mailer.prepend RedmineLostPasswordAudit::Patches::MailerPatch
end

