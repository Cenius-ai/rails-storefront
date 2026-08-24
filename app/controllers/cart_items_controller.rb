class CartItemsController < ApplicationController
  include CartHelper

  def create
    product = Product.find(params[:product_id])
    add_to_cart(product.id, params[:quantity])
    redirect_to product_path(product), notice: "Added “#{product.name}” to your cart."
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "Product not found."
  end

  def destroy
    product = Product.find(params[:id])
    remove_from_cart(product.id)
    redirect_to cart_path, notice: "Removed “#{product.name}” from your cart."
  rescue ActiveRecord::RecordNotFound
    redirect_to cart_path, alert: "Product not found."
  end
end
