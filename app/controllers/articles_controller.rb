class ArticlesController < ApplicationController
 
  def show
    @article = Article.find(params[:id])
  end 

  def index 
    @articles = Article.all
  end 

  def new
    @article = Article.new
  end

  def create
    @article = Article.new(params.require(:article).permit(:title, :description))
    # @article.save
    # redirect_to @article
    if @article.save
      flash[:notice] = "Article was created successfully."
      redirect_to @article
    else
      Rails.logger.debug @article.errors.full_messages    # This prints validation errors in your terminal (server log)
      render 'new', status: :unprocessable_entity         # The request was valid, but the data was invalid
    end

  end

end
