class GameSearchesController < ApplicationController
  def index
    if params[:query].present?
      search_item = params[:query].strip.downcase
      cached = Rails.cache.read(ApicallWorker.cache_key(search_item))

      if cached
        @results = cached
      else
        @results = []
        ApicallWorker.perform_async(search_item)
        flash.now[:notice] = "Your search is running in the background. Refresh this page in a few seconds to see the results!"
      end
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
