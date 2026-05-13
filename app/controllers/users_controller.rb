class UsersController < ApplicationController
  allow_unauthenticated_access only: [:new, :create]
  layout "app"
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      start_new_session_for(@user)
      redirect_to root_path, notice: "¡Bienvenido, #{@user.nombre}!"
    else
      Rails.logger.debug @user.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = current_user
    redirect_to login_path, alert: "Inicia sesión" unless @user
  end

  def edit
    @user = current_user
    redirect_to login_path, alert: "Inicia sesión" unless @user
  end

  def update
    @user = current_user

    if @user.update(user_params)
      redirect_to profile_path, notice: "Perfil actualizado correctamente"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(
      :email_address,
      :password,
      :password_confirmation,
      :usuario,
      :nombre,
      :apellido,
      :institucion,
      :grado_academico,
      :rol_id
    )
  end
end