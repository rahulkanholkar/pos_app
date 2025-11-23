class Customer < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_one :cart, dependent: :destroy
  has_many :orders, dependent: :nullify

  after_create :create_cart

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true


  def create_cart
    Cart.create(customer: self)
  end
end
