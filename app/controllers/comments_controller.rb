class CommentsController < ApplicationController
  before_action :set_comment,      only: %i[edit update destroy]
  before_action :authorize_owner!, only: %i[edit update destroy]

  def index
    @comments = Comment.includes(:user).order(created_at: :desc)
    @comment  = Comment.new
  end

  def create
    @comment = current_user.comments.build(comment_params)

    if @comment.save
      redirect_to comments_path, notice: t("comments.create.notice")
    else
      @comments = Comment.includes(:user).order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @comment.update(comment_params)
      redirect_to comments_path, notice: t("comments.update.notice")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    redirect_to comments_path, notice: t("comments.destroy.notice")
  end

  private

  def set_comment
    @comment = Comment.find(params[:id])
  end

  def authorize_owner!
    return if @comment.owned_by?(current_user)
    redirect_to comments_path, alert: t("comments.create.access")
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
