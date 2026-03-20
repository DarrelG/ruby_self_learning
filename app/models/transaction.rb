class Transaction < ApplicationRecord
    belongs_to :user

    validates :transaction_name, presence: true
    validates :amount, presence: true, numericality: { greater_than: 0 }
    validates :transaction_date, presence: true
end
