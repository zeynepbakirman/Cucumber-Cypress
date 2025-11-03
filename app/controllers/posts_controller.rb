class PostsController < ApplicationController
before_action :set_post, only: [:show, :update, :destroy]
  # GET /posts
  def index
    @posts = Post.all

    render json: @posts
  end
  def show
    # 'before_action' sayesinde @post değişkeni 'set_post' metodu tarafından
    # bizim için zaten bulundu ve hazırlandı.
    render json: @post
  end
  # PUT /posts/1  veya PATCH /posts/1
  def update
    if @post.update(post_params)
      render json: @post
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end
  # GET /posts/1
  def show
    render json: @post
  end
  # DELETE /posts/1
  def destroy
    @post.destroy
    head :no_content
  end


  # POST /posts
  def create
    @post = Post.new(post_params)

    if @post.save
      render json: @post, status: :created, location: @post
    else
      render json: @post.errors, status: :unprocessable_content
    end
  end
  # GET /posts
  def index
    @posts = Post.all
    render json: @posts
  end
  # YENİ METOT (Sadece bu controller içinde kullanılır)
    # 'before_action' tarafından çağrılır
    def set_post
      @post = Post.find(params[:id])
      # Not: Eğer post bulunamazsa bu metot otomatik olarak 404 Not Found hatası döndürür.
    end
  private
    # Bu metod da dün yaptığımız 'create' metodu için sizde olmalı
    def post_params
      # Sizin JSON yapınıza göre 'user_id' de olmalı
      params.require(:post).permit(:title, :content, :user_id)
    end
end
  # PATCH/PUT /posts/1
  def update
    if @post.update(post_params)
      render json: @post
    else
      render json: @post.errors, status: :unprocessable_content
    end
  end

  # DELETE /posts/1
  def destroy
    @post.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_post
      @post = Post.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def post_params
      params.expect(post: [ :title, :content, :user_id ])
    end
end
