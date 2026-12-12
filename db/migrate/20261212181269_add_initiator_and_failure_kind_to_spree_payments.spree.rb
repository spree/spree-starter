# This migration comes from spree (originally 20261205100001)
class AddInitiatorAndFailureKindToSpreePayments < ActiveRecord::Migration[8.1]
  def change
    add_column :spree_payments, :initiator, :string
    add_column :spree_payments, :failure_kind, :string
  end
end
