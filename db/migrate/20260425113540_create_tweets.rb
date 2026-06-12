class CreateTweets < ActiveRecord::Migration[7.2]
  def change
    create_table :tweets do |t|
      t.string :name
      t.text :address
      t.string :genre
      t.text :food

      t.timestamps
    end
  end
end
