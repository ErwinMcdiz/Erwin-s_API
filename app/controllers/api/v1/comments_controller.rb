class Api::V1::CommentsController < ApplicationController
  before_action :set_comment, only: [:destroy, :update]

  def index
  if params[:user_id]
    @comments = Comment.where(user_id: params[:user_id])
  else
    @comments = Comment.all
  end

  render json: @comments
end


  def create
    @comment = Comment.new(comment_params)
    if @comment.save
      render json: @comment, status: :created
    else
      render json: @comment.errors, status: :unprocessable_entity
    end
  end

  def update
    if @comment.update(comment_params)
      render json: @comment, status: :ok
    else
      render json: @comment.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @comment.destroy
    render json: { message: "Comment deleted successfully" }, status: :ok
  end

  private

  def set_comment
    @comment = Comment.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Comment not found" }, status: :not_found
  end

  def comment_params
    params.require(:comment).permit(:user_id, :book_id, :content)
  end
end
