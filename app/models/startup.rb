class Startup < ApplicationRecord
    validates :name, presence: true
    validates :description, presence: true
    has_many :investments, dependent: :destroy
  end
  