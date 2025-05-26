class AddInvestFieldsToStartups < ActiveRecord::Migration[8.0]
  def change
    add_column :startups, :target_amount, :integer
    add_column :startups, :collected_amount, :integer
  end
end
