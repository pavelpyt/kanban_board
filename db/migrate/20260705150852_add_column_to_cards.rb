class AddColumnToCards < ActiveRecord::Migration[8.1]
  def change
    add_reference :cards, :column, null: false, foreign_key: true
  end
end
