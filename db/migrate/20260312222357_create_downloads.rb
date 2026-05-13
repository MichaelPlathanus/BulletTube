class CreateDownloads < ActiveRecord::Migration[8.1]
  def change
    create_table :downloads do |t|
      t.string :url
      t.string :browser
      t.string :mode
      t.string :status
      t.string :title
      t.text :log

      t.timestamps
    end
  end
end
