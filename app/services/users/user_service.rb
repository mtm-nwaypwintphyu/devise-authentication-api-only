module Users
  class UserService
    def initialize(params)
      @params = params
    end

    def update(updated_user)
      user = User.new(@params)
      if updated_user.update(@params)
        return {user: updated_user, status: :updated}
      else
        return {user: updated_user,status: :unprocessable_entity}
      end
    end


    def destroy(user)
      @user = User.find_by(id: user.id)
      return false unless @user  
  
      if @user.destroy
        return true
      else
        return false
      end
    rescue StandardError => error
      return false
    end
    
  end
end
