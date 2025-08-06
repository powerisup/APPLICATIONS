# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb
feeds = [
  {
    name: "TechCrunch Dark Web",
    url: "http://techcrunch.com/tag/dark-web/feed/",
    description: "Covers dark web news and updates"
  },
  {
    name: "Dark Reading",
    url: "http://darkreading.com/rss.xml",
    description: "Focuses on cybersecurity, including dark web trends"
  },
  {
    name: "The Hacker News",
    url: "https://feeds.feedburner.com/TheHackersNews?format=xml",
    description: "Provides cybersecurity news, including dark web insights"
  },
  {
    name: "Darknet Diaries",
    url: "https://podcast.darknetdiaries.com/rss.xml",
    description: "A podcast about cybercrime and the dark web"
  }
]

feeds.each do |feed|
  Feed.find_or_create_by(url: feed[:url]) do |f|
    f.name = feed[:name]
    f.description = feed[:description]
  end
end
