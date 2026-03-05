class CreateBooks < ActiveRecord::Migration[8.0]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.text :description
      t.decimal :price, precision: 8, scale: 2
      t.integer :stock, default: 0
      t.string :category
      t.boolean :available, default: true

      t.timestamps
    end
  end
end
