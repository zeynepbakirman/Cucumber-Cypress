class TagsController < ApplicationController
  before_action :set_tag, only: [:show, :update, :destroy]

  # GET /tags
  def index
    @tags = Tag.all
    render json: @tags
  end

  # GET /tags/1
  def show
    render json: @tag
  end

  # POST /tags
  def create
    @tag = Tag.new(tag_params) 

    if @tag.save
      render json: @tag, status: :created
    else
      render json: @tag.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /tags/1
  def update
    if @tag.update(tag_params)
      render json: @tag
    else
      render json: @tag.errors, status: :unprocessable_entity
    end
  end

  # DELETE /tags/1
  def destroy
    @tag.destroy
    head :no_content
  end

  private
    def set_tag
      @tag = Tag.find(params[:id])
    end

    def tag_params
      # Tag modelinin muhtemelen sadece "name" veya "title" gibi bir alanı var
      params.require(:tag).permit(:name, :title) 
      # Not: Eğer modelinizde bu sütunlardan farklı bir isim varsa (örn: only_name), onu kullanın.
    end
end