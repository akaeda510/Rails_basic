class UserSessionsController < ApplicationController
  skip_before_action :require_login, only: %i[new create]

  def new; end

  def create
    @user = login(params[:email], params[:password])

    if @user
      flash[:success] = t('user_sessions.create.success')
      redirect_to boards_path, success: t('user_sessions.create.success')
    else
      flash[:danger] = t('user_sessions.create.failure')
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    flash[:success] = t('user_sessions.destroy.success')
    redirect_to root_path, status: :see_other
  end
end
