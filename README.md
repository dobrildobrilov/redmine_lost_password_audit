# Redmine Lost Password Audit

**Redmine Lost Password Audit** is a [Redmine](https://www.redmine.org/) plugin that adds the **IP address** and **request date/time** to lost password emails.  
This feature improves security and traceability for password reset requests.

## ✨ Features

- Adds the **user's IP address** to the lost password email
- Adds **date and time** of the request based on the user's time zone
- Supports both HTML and plain text email formats
- Compatible with **Redmine 6.0+**

## 📦 Installation

1. Clone or download this repository into your Redmine `plugins` directory:
   ```bash
   cd /opt/redmine/plugins
   git clone https://github.com/dobrildobrilov/redmine_lost_password_audit.git
   ```

2. Restart Redmine:
   ```bash
   touch /opt/redmine/tmp/restart.txt
   ```

3. Ensure the **Allow password reset via email** setting is enabled in:
   ```
   Administration → Settings → Authentication
   ```

## ⚙️ File Structure

```
plugins/redmine_lost_password_audit/
├── app/views/mailer/lost_password.html.erb     # HTML version of the lost password email
├── app/views/mailer/lost_password.text.erb     # Plain text version of the lost password email
├── init.rb                                     # Registers the plugin with Redmine
├── README.md                                   # Documentation (this file)
├── lib/redmine_lost_password_audit.rb          # Loads all patches for the plugin
├── lib/redmine_lost_password_audit/patches/mailer_patch.rb  # Patch for the Mailer class
├── lib/redmine_lost_password_audit/patches/account_controller_hooks.rb # Hook to capture request data
```

## 🧪 Testing

1. Log out of Redmine.
2. Navigate to `/account/lost_password`.
3. Submit a password reset request.
4. Check your email — it should contain the IP address and date/time of the request.

## 📄 License

This plugin is open-source and can be freely distributed and modified in accordance with its license.
