class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      redirect_to tasks_path, notice: " Welcome to TaskTracker, #{@user.name}!"
    else
      flash.now[:alert] = "There were some errors with your submission."
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :confirm_password)
  end
end
