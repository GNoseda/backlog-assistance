class AddStatusToEpicDrafts < ActiveRecord::Migration[8.1]
  def change
    add_column :epic_drafts, :status, :string
  end
end
