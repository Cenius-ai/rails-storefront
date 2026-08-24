class Product < ApplicationRecord
  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :image_url, presence: true
  validates :category, presence: true

  # Format price for display (e.g., 19.99)
  def formatted_price
    "$#{'%.2f' % price}"
  end
end
