# app/services/game_api_client.rb
class GameApiClient
  BASE_URL = "https://www.freetogame.com/api"

  def search(category = nil)
    url = category.present? ? "#{BASE_URL}/games?category=#{category}" : "#{BASE_URL}/games"

    response = HTTParty.get(url)
    return [] unless response.success?

    JSON.parse(response.body)
  end
end
