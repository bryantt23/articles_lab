class Photo < ApplicationRecord
  has_many :photo_comments, dependent: :destroy
end
