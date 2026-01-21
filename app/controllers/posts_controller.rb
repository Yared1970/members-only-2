class PostsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]
  
  def index
    @posts = Post.includes(:user).order(created_at: :desc)
  end

  def show
    @post = Post.find(params[:id])
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)
    
    if @post.save
      redirect_to @post, notice: 'Post was successfully created.'
    else
      render :new
    end

  def destroy
  @post = Post.find(params[:id])

  if @post.user == current_user
    @post.destroy
    redirect_to root_path, notice: "Post deleted."
  else
    redirect_to root_path, alert: "Not authorized."
  end
end




  end

  private

  def post_params
    params.require(:post).permit(:title, :body)
  end
end
