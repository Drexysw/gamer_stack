class ApicallWorker
  include Sidekiq::Worker

  def perform(search_item)
    results = GameApiClient.new.search(search_item)
    Rails.cache.write(self.class.cache_key(search_item), results, expires_in: 10.minutes)
  end

  def self.cache_key(search_item)
    "game_search:#{search_item}"
  end
end
