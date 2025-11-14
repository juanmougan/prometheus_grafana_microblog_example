class CreateComments < ActiveRecord::Migration[8.0]
  def change
    create_table :comments do |t|
      t.string :author
      t.text :content
      t.integer :status
      t.timestamp :published_at
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end
  end
end
