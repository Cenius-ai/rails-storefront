class CartController < ApplicationController
  include CartHelper

  def show
    @line_items = cart_line_items
    @total = cart_total
  end
end
