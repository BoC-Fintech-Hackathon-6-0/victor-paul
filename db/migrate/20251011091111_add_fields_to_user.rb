class AddFieldsToUser < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :tokens, :integer
    add_column :users, :exp, :integer
  end
end
