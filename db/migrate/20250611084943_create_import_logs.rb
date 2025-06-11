class CreateImportLogs < ActiveRecord::Migration[7.2]
  def change
    create_table :import_logs do |t|
      t.references :contact, null: false, foreign_key: true
      t.string :error_message

      t.timestamps
    end
  end
end
