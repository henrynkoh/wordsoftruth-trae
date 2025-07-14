class TextNote < ApplicationRecord
  # Associations
  belongs_to :user
  
  # Validations
  validates :title, presence: true
  validates :content, presence: true
  validates :status, presence: true
  
  # Scopes
  scope :published, -> { where(status: 'published') }
  scope :draft, -> { where(status: 'draft') }
  scope :archived, -> { where(status: 'archived') }
  
  # Status constants
  STATUSES = %w[draft published archived]
  
  # Callbacks
  before_create :set_default_values
  
  private
  
  def set_default_values
    self.status = 'draft' if self.status.nil?
  end
end
