class User < ApplicationRecord
  has_secure_password
  has_many :categories
  has_many :tasks, through: :categories
  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, confirmation: true
end
