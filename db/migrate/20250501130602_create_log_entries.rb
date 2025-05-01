class CreateLogEntries < ActiveRecord::Migration[8.0]
  def change
    create_table :log_entries do |t|
      t.references :source, foreign_key: true

      # Core log fields
      t.string :level, null: true
      t.datetime :logged_at, null: true
      t.text :message, null: true

      # Rails request-specific fields (nullable)
      t.string :request_id, null: true
      t.string :controller, null: true
      t.string :action, null: true
      t.string :method, null: true
      t.string :path, null: true
      t.integer :status, null: true

      # Context/Metadata fields
      t.jsonb :tags, null: true, default: []
      t.jsonb :data, null: false, default: {}

      # Standard Rails timestamps
      t.timestamps
    end

    add_index :log_entries, [ :source_id, :logged_at ]
    add_index :log_entries, [ :source_id, :level, :logged_at ]
    add_index :log_entries, [ :source_id, :request_id ]

    add_index :log_entries, :tags, using: :gin
    add_index :log_entries, :data, using: :gin
  end
end
