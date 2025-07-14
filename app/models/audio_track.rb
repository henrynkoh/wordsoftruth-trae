class AudioTrack < ApplicationRecord
  # Attachments
  has_one_attached :audio_file
  
  # Validations
  validates :title, presence: true
  validates :duration, presence: true, numericality: { greater_than: 0 }
  
  # Scopes
  scope :active, -> { where(active: true) }
  scope :inactive, -> { where(active: false) }
  
  # Callbacks
  before_create :set_default_values
  
  private
  
  def set_default_values
    self.active = false if self.active.nil?
  end
end
