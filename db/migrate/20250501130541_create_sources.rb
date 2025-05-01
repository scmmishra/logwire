class CreateSources < ActiveRecord::Migration[8.0]
  def change
    create_table :sources do |t|
      t.string :name
      t.string :token

      t.timestamps
    end
    add_index :sources, :name, unique: true
    add_index :sources, :token, unique: true
  end
end
