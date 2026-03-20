class CreateTransactions < ActiveRecord::Migration[8.1]
  def change
    create_table :transactions do |t|
      t.string :transaction_name, null: false
      t.string :transaction_type
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.date :transaction_date, null: false
      t.text :description
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
