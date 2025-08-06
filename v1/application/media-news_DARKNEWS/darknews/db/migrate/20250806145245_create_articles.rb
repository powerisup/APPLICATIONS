class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.references :feed, null: false, foreign_key: true
      t.string :title
      t.string :url
      t.text :summary
      t.text :content
      t.datetime :published_at
      t.string :guid

      t.timestamps
    end
  end
end
