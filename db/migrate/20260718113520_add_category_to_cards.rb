class AddCategoryToCards < ActiveRecord::Migration[8.1]
  def change
    add_column :cards, :category, :string
  end
end
