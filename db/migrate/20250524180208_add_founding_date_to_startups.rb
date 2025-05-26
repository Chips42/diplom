class AddFoundingDateToStartups < ActiveRecord::Migration[8.0]
  def change
    add_column :startups, :founding_date, :date
  end
end
