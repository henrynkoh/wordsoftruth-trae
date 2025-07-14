class Sermon < ApplicationRecord
  # Associations
  has_many :videos, dependent: :destroy
  has_many :jobs, dependent: :destroy
  
  # Validations
  validates :title, presence: true
  validates :source_url, presence: true, uniqueness: true
  
  # Scopes
  scope :processed, -> { where(processed: true) }
  scope :unprocessed, -> { where(processed: false) }
  
  # Status constants
  STATUSES = %w[pending processing completed failed]
  
  # Callbacks
  before_create :set_default_values
  
  private
  
  def set_default_values
    self.processed = false if self.processed.nil?
    self.status = 'pending' if self.status.nil?
  end
end
