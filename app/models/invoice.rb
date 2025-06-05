class Invoice < ApplicationRecord
  belongs_to :customer

  enum :status, { pending: 0, in_progress: 1, completed: 2 }
end
