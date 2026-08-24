module ApplicationHelper
  # Generate a colored gradient placeholder for a product image.
  # Each product gets a distinct, aesthetically chosen color pair.
  def product_image_style(product)
    hue = product.id.to_i * 47 % 360
    "background: linear-gradient(135deg, oklch(0.65 0.12 #{hue}), oklch(0.45 0.15 #{hue + 30}));"
  end
end
