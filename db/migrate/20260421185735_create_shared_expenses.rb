class CreateSharedExpenses < ActiveRecord::Migration[7.2]
  def change
    create_table :shared_expenses do |t|
      t.references :expense, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.decimal :owed

      t.timestamps
    end
  end
end
