module Admin
  class UsersController < Admin::BaseController
    before_action :set_user, only: %i[ edit update destroy edit_password update_password deactivate reactivate ]

    def index
      @users = User.all
    end

    def new
      @user = User.new
    end

    def create
      @user = User.new(user_params)
      if @user.save
        flash[:success] = "User created."
        redirect_to edit_admin_user_path(@user)
      else
        flash.now[:alert] = error_message @user
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @user.update(user_params)
        flash[:success] = "User updated."
        redirect_to edit_admin_user_path(@user)
      else
        flash.now[:alert] = error_message @user
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @user.destroy!
      redirect_to admin_users_path, status: :see_other, notice: "User destroyed."
    end

    def deactivate
      @user.deactivate
      flash[:notice] = "User deactivated."
      redirect_to admin_users_path
    end

    def reactivate
      @user.reactivate
      flash[:notice] = "User reactivated."
      redirect_to admin_users_path
    end

    def edit_password
    end

    def update_password
      if @user.update(user_params)
        flash[:notice] = "Password updated."
        redirect_to edit_admin_user_path(@user)
      else
        flash.now[:alert] = error_message @user
        render :edit_password, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = User.find(params.expect(:id))
    end

    def user_params
      params.expect(user: [ :first_name, :last_name, :email, :password, :password_confirmation ])
    end
  end
end
