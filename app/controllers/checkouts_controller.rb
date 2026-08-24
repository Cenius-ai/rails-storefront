class CheckoutsController < ApplicationController
  include CartHelper

  def show
    if cart_empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end
    @line_items = cart_line_items
    @total = cart_total
  end

  def create
    if cart_empty?
      redirect_to cart_path, alert: "Your cart is empty."
      return
    end

    @line_items = cart_line_items
    @total = cart_total
    @order_number = "ORD-#{Time.current.strftime('%Y%m%d')}-#{SecureRandom.hex(4).upcase}"

    clear_cart
    render :thank_you
  end

  def thank_you
    redirect_to cart_path
  end
end
