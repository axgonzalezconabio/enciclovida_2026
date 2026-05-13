class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      # Cambiar email_address a email
      t.string :email, null: false, index: { unique: true }
      t.string :password_digest, null: false
      
      # Campos adicionales para EncicloVida
      t.string :first_name
      t.string :last_name
      t.string :institution
      t.text :observations
      
      # Campos para auditoría y seguridad
      t.datetime :confirmed_at
      t.string :confirmation_token
      t.datetime :locked_at
      t.integer :failed_attempts, default: 0
      
      t.timestamps
    end
  end
end
