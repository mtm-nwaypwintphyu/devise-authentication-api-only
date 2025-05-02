require_relative '../../forms/posts/post_form.rb'

module Posts
  class PostUsecase
    def initialize(params)
      @params = params
      @form = Posts::PostForm.new(params)
    end

    def create
      begin
        if @form.valid?
          response = Posts::PostService.new(@form.attributes).create
          if response[:status] == :created
            return { post: response[:post], status: :created }
          else
            return { post: response[:post], errors: response[:post].errors.full_messages, status: :unprocessable_entity }
          end
        else
          return { post: nil, errors: @form.errors.full_messages, status: :unprocessable_entity }
        end
      rescue StandardError => error
        return { post: nil, errors: [error.message], status: :unprocessable_entity }
      end
    end

    def update(update_post)
      begin
        if @form.valid?
          response = Posts::PostService.new(@form.attributes.except(:id)).update(update_post)
          if response[:status] == :updated
            return {post: response[:post], status: :updated}
          else
            return { post: response[:post], errors: response[:post].errors.full_messages, status: :unprocessable_entity }
          end
        else
          post = Post.new(@form.attributes)
          post.errors.add(:first_name, @form.errors[:first_name]) if @form.errors[:first_name].any?
          post.errors.add(:last_name, @form.errors[:last_name]) if @form.errors[:last_name].any?
          post.errors.add(:email, @form.errors[:email]) if @form.errors[:email].any?
          return {post: @form, errors: post.errors, status: :unprocessable_entity}
        end
      rescue StandardError => error
        return { post: nil, errors: [error.message], status: :unprocessable_entity }
      end
    end

    def destroy(post)
      begin
      post_service = Posts::PostService.new(nil)
      if post_service.destroy(post)
        return true
      else
        return false
      end
      rescue StandardError => errors
        return false
      end
    end
  end
end