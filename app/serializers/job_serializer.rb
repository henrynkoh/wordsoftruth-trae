class JobSerializer < ActiveModel::Serializer
  attributes :id, :job_type, :status, :progress, :result, :error, :created_at, :updated_at
  
  belongs_to :sermon, optional: true
  belongs_to :video, optional: true
end