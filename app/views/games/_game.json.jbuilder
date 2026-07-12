json.extract! game, :id, :title, :api_id, :cover_url, :status, :user_review, :created_at, :updated_at
json.url game_url(game, format: :json)
