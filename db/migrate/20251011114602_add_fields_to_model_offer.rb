class AddFieldsToModelOffer < ActiveRecord::Migration[8.0]
  def change
    add_column :offers, :category, :string
  end
end
