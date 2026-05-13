class AddCamposExtraToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :usuario, :string
    add_column :users, :nombre, :string
    add_column :users, :apellido, :string
    add_column :users, :institucion, :string
    add_column :users, :grado_academico, :string
    add_column :users, :rol_id, :integer
  end
end
