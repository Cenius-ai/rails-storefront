class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  include CartHelper
  helper_method :cart_items, :cart_empty?, :cart_count, :cart_line_items, :cart_total
end
