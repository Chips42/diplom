class CreateInvestments < ActiveRecord::Migration[8.0]
  def change
    create_table :investments do |t|
      t.integer :amount
      t.references :startup, null: false, foreign_key: true

      t.timestamps
    end
  end
end
