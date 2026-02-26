class Like < ApplicationRecord
  belongs_to :user

  belongs_to :likeable, polymorphic: true

  def summary
    target_name = likeable.try(:title) || likeable.try(:name)
    "#{user.name} лайкнул(а) #{likeable_type} '#{target_name}'"
  end
end
