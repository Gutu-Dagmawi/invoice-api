class Invoice < ApplicationRecord
  belongs_to :customer
  has_many :invoice_items
  has_many :items, through: :invoice_items
  enum :status, { pending: 0, in_progress: 1, completed: 2 }
end
