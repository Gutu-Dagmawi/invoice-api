class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.string :invoice_number
      t.date :generated_on
      t.integer :status
      t.references :customer, null: false, foreign_key: true
      t.float :total_price

      t.timestamps
    end
  end
end
