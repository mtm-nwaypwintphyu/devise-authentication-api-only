module Posts
  class PostService
    def initialize(params)
      @params = params
    end

    def create

      post = Post.new(@params)
      if post.save
        return {post: post, status: :created}
      else
        return {post: post, status: :unprocessable_entity}
      end
    end

    def update(update_post)
        post = Post.new(@params)
        if update_post.update(@params)
          return { post: update_post, status: :updated}
        else
          return { post: update_post, status: :unprocessable_entity}
        end
    end

    def destroy(post)
      @post = Post.find_by(id: post.id)
      return false unless @post
      if @post.destroy
        return true
      else
        return false
      end
    end
  end
end