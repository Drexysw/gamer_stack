class GameSearchesController < ApplicationController
  def index
    if params[:query].present?
      search_term = params[:query].strip.downcase
      @results = GameApiClient.new.search(search_term)
    else
      @results = []
    end
  end
  def show
    @api_id = params[:api_id]

    @game_info = Game.find_by(api_id: @api_id)

    @global_reviews = Review.joins(:game).where(games: { api_id: @api_id }).order(created_at: :desc)
  end
end
