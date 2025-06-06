# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
InvoiceItem.delete_all
Invoice.delete_all
Item.delete_all
Customer.delete_all

# Create customers
5.times do
  Customer.create!(
    name: Faker::Name.name,
    code: Faker::Lorem.unique.word
  )
end

# Create items
10.times do
  Item.create!(
    name: Faker::Commerce.product_name,
    code: Faker::Lorem.unique.word
  )
end

# Create invoices with invoice items
Customer.all.each do |customer|
  2.times do
    invoice = Invoice.create!(
      invoice_number: Faker::Number.between(from: 1001, to: 10000),
      generated_on: Faker::Date.backward(days: 30),
      status: [ :pending, :in_progress, :completed ].sample,
      customer: customer,
      total_price: Faker::Number.decimal(l_digits: 3, r_digits: 2)
    )

    # Add 1-3 invoice items per invoice
    rand(1..3).times do
      InvoiceItem.create!(
        invoice: invoice,
        item: Item.all.sample,
        quantity: Faker::Number.between(from: 1, to: 10),
        price: Faker::Number.decimal(l_digits: 2, r_digits: 2)
      )
    end
  end
end

puts "Seeded #{Customer.count} customers, #{Item.count} items, #{Invoice.count} invoices, and #{InvoiceItem.count} invoice items."
