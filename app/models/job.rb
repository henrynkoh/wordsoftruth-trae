class Job < ApplicationRecord
  # Associations
  belongs_to :sermon, optional: true
  belongs_to :video, optional: true
  
  # Validations
  validates :job_type, presence: true
  validates :status, presence: true
  
  # Scopes
  scope :pending, -> { where(status: 'pending') }
  scope :processing, -> { where(status: 'processing') }
  scope :completed, -> { where(status: 'completed') }
  scope :failed, -> { where(status: 'failed') }
  
  # Job types
  JOB_TYPES = %w[sermon_crawl video_generation youtube_upload]
  
  # Status constants
  STATUSES = %w[pending processing completed failed]
  
  # Callbacks
  before_create :set_default_values
  
  private
  
  def set_default_values
    self.status = 'pending' if self.status.nil?
    self.progress = 0 if self.progress.nil?
  end
end
