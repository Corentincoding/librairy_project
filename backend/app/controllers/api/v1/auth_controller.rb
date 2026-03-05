module Api
  module V1
    class AuthController < BaseController
      before_action :authenticate_user!, only: [ :logout ]
      rate_limit to: 5, within: 5.minutes, only: [ :login, :signup, :reset_password ]

      def login
        # appel méthode de Devise pour trouver un user
        user = User.find_for_database_authentication(email: params[:email])
        # méthode Devise vérifie mot de passe
        if user&.valid_password?(params[:password])
          # création d'un token envoyé au front
          token = JwtService.encode({ user_id: user.id, email: user.email, role: user.role })
          refresh_token = SecureRandom.hex(64)
          # ajout refresh token en base
          # update_column permet d'éviter les callbacks et validations prévues dans le modèle
          user.update_column(:refresh_token, refresh_token)
          cookies.encrypted[:refresh_token] = {
            value: refresh_token,
            httponly: true,
            secure: Rails.env.production?,
            same_site: :lax,
            expires: 7.days.from_now
          }
          render json: {
            access_token: token,
            message: "login ok" },
            status: :ok
        else
          render json: { error: "invalid email or password" }, status: :unauthorized
        end
      end

      def signup
        user = User.new(user_params)
        user.role = "user"

        if user.save
          token = JwtService.encode({ user_id: user.id, email: user.email, role: user.role })
          refresh_token = SecureRandom.hex(64)
          # ajout refresh token en base
          user.update_column(:refresh_token, refresh_token)
          cookies.encrypted[:refresh_token] = {
            value: refresh_token,
            httponly: true,
            secure: Rails.env.production?,
            same_site: :lax,
            expires: 7.days.from_now
          }
          render json: {
            access_token: token,
            message: "signup complete"
          },
          status: :created
          BrevoService.send_welcome_email(user)
        else
          render json: {
            errors: user.errors.full_messages
          }, status: :unprocessable_entity
        end
      end

      def logout
        puts params.inspect
        puts @current_user.inspect
        puts "log out en cours"
        if @current_user
          @current_user.update_column(:refresh_token, nil)
        end
        puts @current_user.refresh_token.inspect

        cookies.delete :refresh_token

        render json: { message: "logout complete" }, status: :ok
      end

      def refresh
        refresh_token = cookies.encrypted[:refresh_token]
        return render json: { error: "unauthorized" }, status: :unauthorized unless refresh_token

        user = User.find_by(refresh_token: refresh_token)
        return render json: { error: "unauthorized" }, status: :unauthorized unless user
        access_token = JwtService.encode(
          user_id: user.id,
          email: user.email,
          role: user.role
        )

        new_refresh_token = SecureRandom.hex(64)
        user.update_column(:refresh_token, new_refresh_token)

        cookies.encrypted[:refresh_token] = {
          value: new_refresh_token,
          httponly: true,
          secure: Rails.env.production?,
          same_site: :lax,
          expires: 7.days.from_now
        }

        render json: { access_token: access_token }, status: :ok
      end

      def reset_password
        email_param = params[:email] || params.dig(:auth, :email)
        user = User.find_by(email: email_param)

        if user
          token = SecureRandom.hex(32)

          user.update_columns(
            reset_password_token: Digest::SHA256.hexdigest(token),
            reset_password_sent_at: Time.current
          )

          reset_url = "http://localhost:5173/reset-password/confirm?token=#{token}"
          BrevoService.send_password_reset_email(user, reset_url)
        end

        render json: {
          message: "If your email exists in our system, you will receive a password reset link shortly."
        }, status: :ok
      end

      def reset_password_confirm
        token = params[:token]
        password = params[:password]

        return render json: { error: "Token missing" }, status: :unprocessable_entity unless token
        return render json: { error: "Password missing" }, status: :unprocessable_entity unless password

        hashed_token = Digest::SHA256.hexdigest(token)

        user = User.find_by(reset_password_token: hashed_token)

        return render json: { error: "Invalid token" }, status: :unauthorized unless user

        if user.reset_password_sent_at < 2.hours.ago
          return render json: { error: "Token expired" }, status: :unauthorized
        end

        user.update!(
          password: password,
          refresh_token: nil,
          reset_password_token: nil,
          reset_password_sent_at: nil
        )
        cookies.delete :refresh_token

        render json: { message: "Password successfully updated" }, status: :ok
        BrevoService.send_password_reset_confirmation_email(user)
      end

      private

      def user_params
        params.require(:user).permit(:email, :password)
      end
    end
  end
end
