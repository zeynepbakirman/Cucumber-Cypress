class UsersController < ApplicationController
  before_action :set_user, only: %i[ show update destroy ]

  # GET /users
  # Tüm kullanıcıları listeler
  def index
    @users = User.all
    render json: @users
  end

  # GET /users/1
  # ID'ye göre tek bir kullanıcıyı gösterir
  def show
    render json: @user
  end

  # POST /users
  # Yeni bir kullanıcı oluşturur
  def create
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :created, location: @user
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /users/1
  # Mevcut bir kullanıcıyı günceller
  def update
    if @user.update(user_params)
      render json: @user
    else
      render json: @user.errors, status: :unprocessable_entity
    end
  end

  # DELETE /users/1
  # Mevcut bir kullanıcıyı siler
  def destroy
    @user.destroy!
    head :no_content # Silme sonrası 'İçerik Yok' (204) durumu döner
  end

  private
    # 'before_action' tarafından kullanılır: ilgili kullanıcıyı bulur
    def set_user
      @user = User.find(params[:id])
    end

    # Güvenli parametre listesi (Strong Parameters)
    def user_params
      # Gelen JSON'ın { "user": { ... } } yapısında olmasını bekler
      params.require(:user).permit(:name, :email)
    end
end