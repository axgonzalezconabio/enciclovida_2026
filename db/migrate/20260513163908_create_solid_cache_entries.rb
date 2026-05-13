class CreateSolidCacheEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :solid_cache_entries, id: false do |t|
      t.bigint :key_hash, null: false, primary_key: true
      t.string :key, null: false
      t.binary :value, null: false
      t.datetime :created_at, null: false
      t.datetime :expires_at
      
      t.index :key, unique: true
      t.index :expires_at
    end
  end
end
