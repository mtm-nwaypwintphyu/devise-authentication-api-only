class Api::PostsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post, only: %i[show update destroy]

  def index
    @post = Post.all
    render json: @post.map { |post| PostSerializer.new(post).serializable_hash[:data][:attributes] }
  end

  def show
    render json: PostSerializer.new(@post).serializable_hash[:data][:attributes]
  end

  def create
    merged_params = post_params.merge(user_id: current_user.id)

    response = Posts::PostUsecase.new(merged_params).create

    if response[:status] == :created
      render json: { post: response[:post] }, status: :created
    else
      render json: { errors: response[:errors] || ['Unknown error'] }, status: :unprocessable_entity
    end
  rescue StandardError => error
    render json: { errors: [error.message] }, status: :internal_server_error
  end

  def update
    post_usecase = Posts::PostUsecase.new(post_params.merge(user_id:current_user.id))
    response = post_usecase.update(@post)
    if response[:status] == :updated
      render json: { message: "Post updated successfully", status: :updated }, status: :ok
    else
      render json: { errors: response[:errors] }, status: :unprocessable_entity

    end
  end

  def destroy
    post_usecase = Posts::PostUsecase.new(nil)
    response = post_usecase.destroy(@post)

    if response 
      render json: { message: "Post deleted successfully", status: :ok}, status: :ok
    else
      render json: { message: "Error deleting post", status: :unprocessable_entity }, status: :unprocessable_entity
    end
  end

  

  private

  def set_post
    @post = Post.find_by(id: params[:id])
    unless @post
      render json: { error: 'Post not found' }, status: :not_found
    end
  end

  def post_params
    params.require(:post).permit(:title, :content, :user_id)
  end


end
