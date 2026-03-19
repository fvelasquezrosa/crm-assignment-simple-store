require "csv"

Product.destroy_all
Category.destroy_all

csv_file = Rails.root.join("db/products.csv")

rows = CSV.foreach(csv_file, headers: true, header_converters: :symbol)

rows.each_with_index do |row, i|
  # row is a CSV::Row. Convert to hash for easier handling
  data = row.to_h

  # Clean up values (remove extra spaces)
  name  = data[:name]&.strip
  desc  = data[:description]&.strip
  price = data[:price]&.to_s&.strip
  qty   = data[:stock_quantity]&.to_s&.strip
  cat   = data[:category]&.strip

  # Skip bad rows (prevents validation crash)
  if name.nil? || name.empty? || qty.nil? || qty.empty?
    puts "Skipping row #{i + 1} (missing name or stock_quantity)"
    next
  end

  category = Category.find_or_create_by!(name: cat)

  Product.create!(
    title: name,
    description: desc,
    price: price,
    stock_quantity: qty,
    category: category
  )
end

puts "Seeded #{Category.count} categories and #{Product.count} products."AdminUser.create!(email: 'admin@example.com', password: 'password', password_confirmation: 'password') if Rails.env.development?