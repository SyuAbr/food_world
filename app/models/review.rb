class Review < ApplicationRecord
  belongs_to :user

  belongs_to :reviewable, polymorphic: true

  validates :rating, inclusion: { in: 1..5 }

  def summary
    target_name = reviewable.try(:title) || reviewable.try(:name)
    "#{user.name} оставил(а) отзыв для #{reviewable_type} '#{target_name}': #{body} (#{rating})"
  end
end
