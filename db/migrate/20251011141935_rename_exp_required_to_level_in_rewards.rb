class RenameExpRequiredToLevelInRewards < ActiveRecord::Migration[8.0]
  def change
    rename_column :rewards, :exp_required, :level
  end
end
