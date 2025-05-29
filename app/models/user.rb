class User < ApplicationRecord
  has_secure_password
  has_many :messages, dependent: :destroy

  validates :email, presence: true, uniqueness: true

  def initial
    @initial ||= email.first
  end
end
