class CreateOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :offers do |t|
      t.string :description
      t.integer :tokens
      t.integer :exp_required

      t.timestamps
    end
  end
end
