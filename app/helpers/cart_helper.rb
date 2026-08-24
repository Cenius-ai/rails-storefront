module CartHelper
  CART_SESSION_KEY = :cart_items

  # Returns hash of { product_id => quantity }
  def cart_items
    session[CART_SESSION_KEY] ||= {}
  end

  def cart_empty?
    cart_items.empty?
  end

  def cart_count
    cart_items.values.sum
  end

  def add_to_cart(product_id, quantity = 1)
    product_id = product_id.to_s
    qty = quantity.to_i
    qty = 1 if qty < 1
    cart_items[product_id] = (cart_items[product_id] || 0) + qty
  end

  def remove_from_cart(product_id)
    cart_items.delete(product_id.to_s)
  end

  def clear_cart
    session.delete(CART_SESSION_KEY)
  end

  # Returns array of hashes: [{ product:, quantity:, line_total: }, ...]
  def cart_line_items
    product_ids = cart_items.keys
    return [] if product_ids.empty?

    products = Product.where(id: product_ids).index_by(&:id)
    cart_items.map do |pid, qty|
      product = products[pid.to_i]
      next unless product
      { product: product, quantity: qty, line_total: product.price * qty }
    end.compact
  end

  def cart_total
    cart_line_items.sum { |li| li[:line_total] }
  end
end
