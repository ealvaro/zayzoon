class CreateEarnings < ActiveRecord::Migration[7.1]
  def change
    create_table :earnings do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :earning_date, null: false
      t.decimal :amount, precision: 12, scale: 2, null: false

      t.timestamps
    end
  end
end
