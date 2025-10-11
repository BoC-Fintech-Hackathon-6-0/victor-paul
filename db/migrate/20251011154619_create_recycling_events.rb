class CreateRecyclingEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :recycling_events do |t|
      t.references :user, null: false, foreign_key: true
      t.date :transaction_date
      t.integer :amount

      t.timestamps
    end
  end
end
