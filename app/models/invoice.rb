class Invoice < ApplicationRecord
  belongs_to :customer
  has_many :invoice_items
  has_many :items, through: :invoice_items
  enum :status, { pending: 0, in_progress: 1, completed: 2 }

  validates :invoice_number, :generated_on, :status, :customer_id, :total_price, presence: true
  validates :invoice_number, uniqueness: true
end
