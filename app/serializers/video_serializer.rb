class VideoSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers
  
  attributes :id, :title, :description, :status, :view_count, :created_at, :updated_at, :file_url
  
  belongs_to :sermon
  has_many :jobs
  
  def file_url
    if object.file.attached?
      rails_blob_url(object.file, only_path: true)
    end
  end
end