class Item < ApplicationRecord
  has_many :invoice_items
  has_many :invoices, through: :invoice_items

  validates :code, :name, presence: true
  validates :code, uniqueness: true
end
