class Project < ApplicationRecord
  has_many :epic_drafts, dependent: :destroy

  validates :name, presence: true
  validates :jira_project_key, presence: true
end