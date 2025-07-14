class Theme < ApplicationRecord
  # Validations
  validates :name, presence: true, uniqueness: true
  validates :background_color, presence: true
  validates :text_color, presence: true
  validates :font_family, presence: true
  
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
