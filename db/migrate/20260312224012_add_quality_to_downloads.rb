class AddQualityToDownloads < ActiveRecord::Migration[8.1]
  def change
    add_column :downloads, :quality, :string
  end
end
