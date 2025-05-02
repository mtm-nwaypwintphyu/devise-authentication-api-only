module Posts
  class PostForm < BaseForm
    
    attribute :title, String
    attribute :content, String
    attribute :user_id, Integer

    validates :title, presence: { message: "cannot be empty." }
    validates :content, presence: { message: "cannot be empty." }
    validates :user_id, presence: { message: "cannot be empty." }


  end
end