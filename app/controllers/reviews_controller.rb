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

  private

  def review_params
    params.require(:review).permit(:content, :rating)
  end
end