class Order < ApplicationRecord
  belongs_to :product
  belongs_to :user

  validates :product_id,
    presence: true

  validates :user_id,
    presence: true

  validates :delivery_date,
    presence: true
end
