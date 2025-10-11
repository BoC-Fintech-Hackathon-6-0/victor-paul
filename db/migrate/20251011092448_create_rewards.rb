class CreateRewards < ActiveRecord::Migration[8.0]
  def change
    create_table :rewards do |t|
      t.string :description
      t.integer :exp_required

      t.timestamps
    end
  end
end
