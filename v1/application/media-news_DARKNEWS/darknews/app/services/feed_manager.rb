# app/services/feed_manager.rb
class FeedManager
  def self.schedule_fetches
    Feed.find_each do |feed|
      FeedFetcher.perform_async(feed.id)
    end
  end
