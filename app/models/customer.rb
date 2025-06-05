class Customer < ApplicationRecord
  has_many :invoices
  validates_presence_of :code, :name
  validates_uniqueness_of :code
end
