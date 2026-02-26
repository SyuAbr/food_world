class User < ApplicationRecord
  has_many :recipes, dependent: :destroy

  has_many :reviews, dependent: :destroy

  has_many :likes, dependent: :destroy

  def all_recipes_summary
    recipes.map do |r|
      "#{r.title} (#{r.reviews.count} отзывов, #{r.likes.count} лайков, средний рейтинг: #{r.average_rating})"
    end
  end
end
