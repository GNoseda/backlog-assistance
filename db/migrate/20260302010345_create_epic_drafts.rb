class CreateEpicDrafts < ActiveRecord::Migration[8.1]
  def change
    create_table :epic_drafts do |t|
      t.references :project, null: false, foreign_key: true
      t.string :summary
      t.text :description
      t.string :jira_issue_key

      t.timestamps
    end
  end
end
