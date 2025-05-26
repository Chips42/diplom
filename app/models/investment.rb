class Investment < ApplicationRecord
  belongs_to :startup
  belongs_to :startup
  validates :amount, numericality: { greater_than: 0 }
end
