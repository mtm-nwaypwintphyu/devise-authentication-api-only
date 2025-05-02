class PostSerializer < ActiveModel::Serializer
  include JSONAPI::Serializer

  attributes :id, :title, :content, :user_id
  

  def created_at
    created_at = object.created_at.strftime("%m-%d-%y")
  end

  def updated_at
    updated_at = object.updated_at.strftime("%m-%d-%y")
  end
end
