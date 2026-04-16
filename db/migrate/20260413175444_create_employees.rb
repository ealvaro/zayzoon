class CreateEmployees < ActiveRecord::Migration[7.1]
  def change
    create_table :employees do |t|
      t.references :employer, null: false, foreign_key: true
      t.string :name, null: false
      t.string :external_ref, null: false

      t.timestamps
    end

    add_index :employees, [:employer_id, :external_ref], unique: true
  end
end
