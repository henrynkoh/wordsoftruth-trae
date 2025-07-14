class RequestSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :source_url, :status, :created_at, :updated_at
  
  belongs_to :user
  
  def user
    {
      id: object.user.id,
      name: object.user.name,
      email: object.user.email
    }
  end
end