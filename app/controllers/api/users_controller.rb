class Api::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: %i[ update destroy ]


  def index
    @users = User.all
    render json: @users.map { |user| UserSerializer.new(user).serializable_hash[:data][:attributes] }
  end

  def show
    render json: UserSerializer.new(current_user).serializable_hash[:data][:attributes]
  end


  def update
    update_user = Users::UserUsecase.new(user_params)
    response = update_user.update(@user)
    
    if response && response[:status] == :updated
      render json: { message: "User updated successfully", status: :updated }, status: :ok
    else
      render json: { errors: response[:errors] }, status: :unprocessable_entity
    end
  end


  def destroy
    user_usecase = Users::UserUsecase.new(nil)
    if user_usecase.destroy(@user)
      render json: { message: "User deleted successfully", status: :ok}, status: :ok
    else
      render json: { message: "Error deleting user", status: :unprocessable_entity }, status: :unprocessable_entity
    end
  end
  

  private 

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email )
  end

  def set_user
    @user = User.find_by(id: params[:id])
    unless @user
      render json: { error: 'User not found' }, status: :not_found
    end
  end
  

end
