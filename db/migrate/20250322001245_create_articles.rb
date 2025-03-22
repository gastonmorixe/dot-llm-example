class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.string :subtitle, null: false
      t.references :author, null: false, foreign_key: { to_table: :users }
      t.text :content

      t.timestamps
    end
  end
end
