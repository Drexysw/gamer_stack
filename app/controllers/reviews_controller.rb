class ReviewsController < ApplicationController
  before_action :authenticate_user!

  def create
    @game = current_user.games.find(params[:game_id])
    @review = @game.reviews.build(review_params)
    @review.user = current_user
    if @review.save
      redirect_to game_path(@game), notice: "Review added!"
    else
      redirect_to game_path(@game), alert: "Failed to add review."
    end
  end

  def edit
    @game = current_user.games.find(params[:game_id])
    @review = @game.reviews.find(params[:id])
  end

  def update
    @game = current_user.games.find(params[:game_id])
    @review = @game.reviews.find(params[:id])
    if @review.update(review_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to game_path(@game), notice: "Review updated!" }
      end
    else
      render :edit
    end
  end

  def destroy
    @game = current_user.games.find(params[:game_id])
    @review = @game.reviews.find(params[:id])
    @review.destroy
    redirect_to game_path(@game), notice: "Review deleted!"
  end

  private
  def review_params
    params.require(:review).permit(:content, :rating)
  end
end
