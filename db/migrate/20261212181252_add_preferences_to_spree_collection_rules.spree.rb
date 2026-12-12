# This migration comes from spree (originally 20261105100002)
# Per-type options: a category rule's `include_descendants`, the `currency`
# a price or sale rule reads prices in.
class AddPreferencesToSpreeCollectionRules < ActiveRecord::Migration[8.1]
  def change
    change_table :spree_collection_rules do |t|
      if t.respond_to?(:jsonb)
        t.jsonb :preferences
      else
        t.json :preferences
      end
    end
  end
end
