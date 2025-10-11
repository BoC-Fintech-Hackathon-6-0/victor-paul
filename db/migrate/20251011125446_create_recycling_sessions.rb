class CreateRecyclingSessions < ActiveRecord::Migration[8.0]
  def change
    create_table :recycling_sessions do |t|
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
