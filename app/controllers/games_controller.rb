class GamesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_game, only: %i[ show destroy ]
  # GET /games or /games.json
  def index
  @games = current_user.games
  end

  # GET /games/1 or /games/1.json
  def show
    @game = current_user.games.find(params[:id])
    @reviews = @game.reviews.order(created_at: :desc)
    @review = @game.reviews.build
  end

  def new
    @game = Game.new
  end

  # POST /games or /games.json
  def create
    @game = current_user.games.build(game_params)
    @game.status = "Backlog"
    if @game.save
      redirect_to games_path, notice: "'#{@game.title}' was successfully added to your backlog!"
    else
      redirect_to game_search_path(query: params.dig(:game, :genre)), alert: @game.errors.full_messages.to_sentence
    end
  end

  # DELETE /games/1 or /games/1.json
  def destroy
    @game.destroy!

    respond_to do |format|
      format.html { redirect_to games_path, notice: "Game was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_game
      @game = current_user.games.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def game_params
      params.expect(game: [ :title, :api_id, :cover_url, :status, :user_review ])
    end
end
