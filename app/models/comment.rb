class Comment < ApplicationRecord
  belongs_to :post

  enum :status, { visible: 0, hidden: 1 }

  validates :author, presence: true
  validates :content, presence: true
  validates :status, presence: true
end
