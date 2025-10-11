class CreateUserOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :user_offers do |t|
      t.references :offer, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :tokens

      t.timestamps
    end
  end
end
