class UserController < ApplicationController
    def create
        @user = User.new(user_params)
        @user.save ? session[:user_id] = @user.id, redirect_to root_path : render("authentication/signup")
    end

    def login
        @user = find_user
        @user.authenticate(params[:user][:password]) ? session[:user_id] = @user.id, redirect_to(root_path) : redirect_to(login_path)
    end

    def find_user
        @user = User.find_by(email: params[:user][:email])
        return @user
    end

    private

    def user_params
        params.require(:user).permit(:name, :email, :password)
    end
end
