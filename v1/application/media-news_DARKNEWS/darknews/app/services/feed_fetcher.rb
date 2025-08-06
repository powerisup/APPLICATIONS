# app/services/feed_fetcher.rb
class FeedFetcher
  include Sidekiq::Worker

  def perform(feed_id)
    feed = Feed.find(feed_id)
    xml = HTTParty.get(feed.url).body
    parsed = Feedjira.parse(xml)

    parsed.entries.each do |entry|
      Article.find_or_create_by(guid: entry.entry_id || entry.url) do |article|
        article.feed = feed
        article.title = entry.title
        article.url = entry.url
        article.summary = entry.summary
        article.content = entry.content || entry.summary
        article.published_at = entry.published
      end
    end

    feed.update(last_fetched_at: Time.current)
  rescue StandardError => e
    Rails.logger.error "Error fetching feed #{feed.id}: #{e.message}"
  end
