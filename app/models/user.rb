class User < ApplicationRecord
  # Authentication
  has_secure_password
  
  # Associations
  has_many :text_notes, dependent: :destroy
  has_many :requests, dependent: :destroy
  
  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true
  validates :role, presence: true
  
  # Roles
  ROLES = %w[admin editor viewer]
  
  # Scopes
  scope :admins, -> { where(role: 'admin') }
  scope :editors, -> { where(role: 'editor') }
  scope :viewers, -> { where(role: 'viewer') }
  
  # Role methods
  def admin?
    role == 'admin'
  end
  
  def editor?
    role == 'editor' || admin?
  end
  
  def viewer?
    role == 'viewer' || editor?
  end
end
