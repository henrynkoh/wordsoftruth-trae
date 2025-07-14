class Video < ApplicationRecord
  # Associations
  belongs_to :sermon
  has_many :jobs, dependent: :destroy
  has_one_attached :file
  
  # Validations
  validates :title, presence: true
  validates :status, presence: true
  
  # Scopes
  scope :published, -> { where(status: 'published') }
  scope :processing, -> { where(status: 'processing') }
  scope :failed, -> { where(status: 'failed') }
  
  # Status constants
  STATUSES = %w[draft processing published failed]
  
  # Callbacks
  before_create :set_default_values
  
  private
  
  def set_default_values
    self.status = 'draft' if self.status.nil?
    self.view_count = 0 if self.view_count.nil?
  end
end
