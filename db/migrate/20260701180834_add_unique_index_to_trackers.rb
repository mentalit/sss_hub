class AddUniqueIndexToTrackers < ActiveRecord::Migration[8.1]
  def change
    add_index :trackers,
              [:store_id, :date, :art_num, :counter],
              unique: true,
              name: "index_trackers_on_store_date_artnum_counter",
              if_not_exists: true
  end
end
