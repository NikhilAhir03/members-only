class PostsController < ApplicationController
  before_action :authenticate_user!, only: %i[ new create ]

  def index
    @posts = Post.includes(:user).order(created_at: :desc)
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to posts_path, notice: "Your secret has been posted."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def post_params
      params.expect(post: [ :title, :body ])
    end
end
