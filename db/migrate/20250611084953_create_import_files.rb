class CreateImportFiles < ActiveRecord::Migration[7.2]
  def change
    create_table :import_files do |t|
      t.string :status
      t.references :user, null: false, foreign_key: true
      t.string :file_name

      t.timestamps
    end
  end
end
