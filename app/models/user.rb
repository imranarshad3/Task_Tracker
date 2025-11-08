class User < ApplicationRecord
  has_secure_password

  has_many :tasks, dependent: :destroy
  validates :email,
            presence: true,
            uniqueness: { case_sensitive: false },
            format: { with: ConstantData::VALID_EMAIL_REGEX }
  validates :password,
            presence: true,
            length: { minimum: 6 },
            if: :password_digest_changed?
end
