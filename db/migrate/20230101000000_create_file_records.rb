class CreateFileRecords < ActiveRecord::Migration[7.1]
  def change
    create_table :file_records do |t|
      t.string :filename, null: false
      t.string :content_type
      t.bigint :byte_size

      t.timestamps
    end
  end
end