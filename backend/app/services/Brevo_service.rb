require "uri"
require "net/http"

class BrevoService
  def self.get_account_info
    url = URI("https://api.brevo.com/v3/account")
    http = Net::HTTP.new(url.host, url.port)
    http.use_ssl = true
    request = Net::HTTP::Get.new(url)
    request["api-key"] = ENV["BREVO_API_KEY"]
    response = http.request(request)
    puts response.read_body
  end

  def self.send_password_reset_email(user, reset_url)
    payload = {
      sender: {
        email: ENV["BREVO_SENDER_EMAIL"],
        name: ENV["BREVO_SENDER_NAME"]
      },
      to: [
        {
          email: user.email
        }
      ],
      subject: "Réinitialisation de votre mot de passe",
      params: {
        reset_url: reset_url,
        email: user.email
      },
      htmlContent: <<~HTML
        <html>
          <body>
            <p>Bonjour,</p>
            <p>Vous avez demandé à réinitialiser votre mot de passe.</p>
            <p>
              <a href="{{params.reset_url}}">
                Cliquez ici pour définir un nouveau mot de passe
              </a>
            </p>
            <p>Si vous n'êtes pas à l'origine de cette demande, ignorez cet email.</p>
          </body>
        </html>
      HTML
    }

    send_email(payload)
  end

  def self.send_password_reset_confirmation_email(user)
    payload = {
      sender: {
        email: ENV["BREVO_SENDER_EMAIL"],
        name: ENV["BREVO_SENDER_NAME"]
      },
      to: [
        {
          email: user.email
        }
      ],
      subject: "Votre mot de passe a été réinitialisé",
      htmlContent: <<~HTML
        <html>
          <body>
            <p>Bonjour,</p>
            <p>Votre mot de passe a été réinitialisé avec succès.</p>
            <p>Si vous n'êtes pas à l'origine de cette action, contactez notre support immédiatement.</p>
          </body>
        </html>
      HTML
    }

    send_email(payload)
  end

  def self.send_welcome_email(user)
    payload = {
      sender: {
        email: ENV["BREVO_SENDER_EMAIL"],
        name: ENV["BREVO_SENDER_NAME"]
      },
      to: [
        {
          email: user.email
        }
      ],
      subject: "Bienvenue sur notre application",
      htmlContent: <<~HTML
        <html>
          <body>
            <h1>Bienvenue #{user.email} sur notre application !</h1>
            <p>Nous sommes ravis de vous compter parmi nos utilisateurs.</p>
            <p>Si vous avez des questions, n'hésitez pas à nous contacter.</p>
          </body>
        </html>
      HTML
    }

    send_email(payload)
  end

  private

  def self.send_email(payload)
    url = URI("https://api.brevo.com/v3/smtp/email")
    http = Net::HTTP.new(url.host, url.port)
    http.use_ssl = true

    request = Net::HTTP::Post.new(url)
    request["api-key"] = ENV["BREVO_API_KEY"]
    request["accept"] = "application/json"
    request["content-type"] = "application/json"
    request.body = payload.to_json

    response = http.request(request)

    Rails.logger.info("[BrevoService] Email sent: #{response.code}")
    puts "STATUS: #{response.code}"
    puts "HEADERS: #{response.to_hash}"
    puts "BODY: #{response.body}"
    response
  rescue StandardError => e
    Rails.logger.error("[BrevoService] Email error: #{e.message}")
    nil
  end
end
