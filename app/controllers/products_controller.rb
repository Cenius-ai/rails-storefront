class ProductsController < ApplicationController
  def index
    @products = Product.order(created_at: :asc)
  end

  def show
    @product = Product.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render plain: "Product not found", status: :not_found
  end
end
