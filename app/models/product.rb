class Product < ApplicationRecord
  has_one_attached :featured_image
  hash_rich_text :description
  validates :name, presence: true, length: { minimum: 2 }
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }
end
