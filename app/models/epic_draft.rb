class EpicDraft < ApplicationRecord
  belongs_to :project

  validates :summary, presence: true
  validates :description, presence: true, unless: :draft?

  after_initialize :set_default_status, if: :new_record?

  def draft?
    status == "draft"
  end

  def generated?
    status == "generated"
  end

  def created?
    status == "created"
  end

  private

  def set_default_status
    self.status ||= "draft"
  end
end