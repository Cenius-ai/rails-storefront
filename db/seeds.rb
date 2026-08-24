# Seeds for SimpleStore — idempotent, realistic demo products.
# Run: ruby bin/rails db:seed

products = [
  {
    name: "The Selby Cookbook",
    description: "A collection of seasonal recipes from the Selby farmstead, spanning spring greens to winter braises. Every dish is photographed in natural light on the family's heirloom tableware. Hardcover, 320 pages with lay-flat binding for kitchen use.",
    price: 42.00,
    image_url: "selby-cookbook",
    category: "Books"
  },
  {
    name: "Meridian No. 3 Espresso Blend",
    description: "Single-origin Ethiopian Yirgacheffe roasted in micro-batches at our Portland roastery. Expect notes of blueberry, dark chocolate, and toasted hazelnut with a velvety crema. 12 oz whole bean, packaged in a nitrogen-flushed valved bag.",
    price: 18.50,
    image_url: "meridian-espresso",
    category: "Pantry"
  },
  {
    name: "Linen Apron — Indigo Stripe",
    description: "Heavyweight 280 gsm French linen woven in small lots near Cambrai. Cross-back design distributes weight across the shoulders; deep divided pocket holds a tasting spoon and notebook. Pre-washed for softness, machine-washable.",
    price: 68.00,
    image_url: "linen-apron",
    category: "Kitchen"
  },
  {
    name: "Field Notes: Kitchen Journal",
    description: "A 96-page undated journal for tracking recipe development, tasting notes, and market hauls. Printed on 70# Finch Opaque smooth with a soy-based ink; wire-o binding lets it lie flat on the counter. 5.5 × 8.5 inches.",
    price: 14.00,
    image_url: "kitchen-journal",
    category: "Books"
  },
  {
    name: "Beechwood Spatula Set",
    description: "Three hand-carved beechwood spatulas from a fifth-generation workshop in the Auvergne. Left-handed, right-handed, and flat-edge profiles cover every pan scrape. Finished with food-grade mineral oil; hand-wash only.",
    price: 36.00,
    image_url: "beechwood-spatulas",
    category: "Kitchen"
  },
  {
    name: "Sicilian Olive Oil — 2025 Harvest",
    description: "Cold-extracted Nocellara del Belice olives from a single estate near Trapani. Grassy and peppery with a clean almond finish. 500 ml in dark glass with a ceramic pour-spout. Acidity below 0.3%.",
    price: 29.00,
    image_url: "sicilian-olive-oil",
    category: "Pantry"
  },
  {
    name: "Salt & Pepper: The Architecture of Seasoning",
    description: "An exploration of how salt and pepper shaped trade routes, cuisine, and culture across six continents. Richly illustrated with maps, botanical plates, and contemporary photography. Foreword by Ruth Reichl.",
    price: 38.00,
    image_url: "salt-pepper-book",
    category: "Books"
  },
  {
    name: "Cast Iron Skillet — 10-inch",
    description: "Pre-seasoned with organic flaxseed oil at the foundry in Lancaster, Pennsylvania. Smooth cooking surface machined to 80-grit finish; helper handle for easy two-handed lifting. Oven-safe to 500°F. Lifetime warranty.",
    price: 54.00,
    image_url: "cast-iron-skillet",
    category: "Kitchen"
  }
]

products.each do |attrs|
  Product.find_or_create_by!(name: attrs[:name]) do |p|
    p.description = attrs[:description]
    p.price = attrs[:price]
    p.image_url = attrs[:image_url]
    p.category = attrs[:category]
  end
end

puts "Seeded #{Product.count} products."
