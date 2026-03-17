class User < ApplicationRecord
  ROLES = %w[user subscriber employee admin].freeze
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  # Devise catch le mot de passe avant de le chiffrer, on peut faire un crud normal pour un user
  # il est transformé en encrypted_password avant d'être enregistré
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 8 }

  validate :password_complexity
  validate :password_not_equal_email
  validates :role, inclusion: { in: ROLES }


  def admin?
    role == "admin"
  end

  def employee?
    role == "employee"
  end

  def subscriber?
    role == "subscriber"
  end

  has_many :orders, dependent: :nullify

  private

  def password_complexity
    return if password.blank?

    unless password.match?(/(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9])/)
      errors.add :password,
        "must include uppercase, lowercase, number and special character"
    end
  end

  def password_not_equal_email
    return if password.blank? || email.blank?

    if password.downcase.include?(email.split("@").first.downcase)
      errors.add :password, "cannot contain your email"
    end
  end
end
