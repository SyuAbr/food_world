class Recipe < ApplicationRecord
  belongs_to :user

  has_many :reviews, as: :reviewable, dependent: :destroy

  has_many :likes, as: :likeable, dependent: :destroy


  def average_rating
    reviews.average(:rating).to_f.round(2)
  end

  def reviews_summary
    reviews.map { |r| "#{r.user.name} оценил(а) #{r.rating}: #{r.body}" }
  end
end
