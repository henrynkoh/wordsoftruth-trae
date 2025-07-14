class Request < ApplicationRecord
  # Associations
  belongs_to :user
  
  # Validations
  validates :title, presence: true
  validates :source_url, presence: true
  validates :status, presence: true
  
  # Statuses
  STATUSES = %w[pending approved rejected completed]
  
  # Scopes
  scope :pending, -> { where(status: 'pending') }
  scope :approved, -> { where(status: 'approved') }
  scope :rejected, -> { where(status: 'rejected') }
  scope :completed, -> { where(status: 'completed') }
  
  # Callbacks
  before_create :set_default_status
  
  private
  
  def set_default_status
    self.status ||= 'pending'
  end
end
