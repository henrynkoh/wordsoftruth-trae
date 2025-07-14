class SermonSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :source_url, :processed, :status, :created_at, :updated_at
  
  has_many :videos
  has_many :jobs
end