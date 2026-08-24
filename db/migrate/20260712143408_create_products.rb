class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description, null: false
      t.decimal :price, precision: 8, scale: 2, null: false
      t.string :image_url, null: false
      t.string :category, null: false

      t.timestamps
    end

    add_check_constraint :products, "price > 0", name: "price_positive"
  end
end
