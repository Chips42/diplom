class AddWebsiteToStartups < ActiveRecord::Migration[8.0]
  def change
    add_column :startups, :website, :string
  end
end
