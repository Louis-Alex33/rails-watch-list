class MoviesController < ApplicationController

  def index
    @movies = Movies.all
  end

  def show
  @movie = Movies.find(params[:id])
  end

  def new
    @movie = Movies.new
  end

  def create
    @movie = Movies.new(movie_params)
    @movie.save
    redirect_to movies_path(@task)
  end

  def edit
    @movie = Movies.find(params[:id])
  end

  def update
    @movie = Movies.find(params[:id])
    @movie.update(movie_params)
    redirect_to movies_path
  end

  def destroy
    @movie = Movies.find(params[:id])
    @movie.destroy
    redirect_to movies_path, status: :see_other
  end

  private

  def movie_params
  params.require(:movie).permit(:title, :details, :completed)
  end

end
