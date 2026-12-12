# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_12_181273) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pg_trgm"

  create_table "action_text_rich_texts", force: :cascade do |t|
    t.string "name", null: false
    t.text "body"
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "locale", null: false
    t.index ["record_type", "record_id", "name", "locale"], name: "index_action_text_rich_texts_uniqueness", unique: true
  end

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.bigint "store_id"
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
    t.index ["store_id"], name: "index_active_storage_blobs_on_store_id"
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "friendly_id_slugs", force: :cascade do |t|
    t.string "slug", null: false
    t.bigint "sluggable_id", null: false
    t.string "sluggable_type", limit: 50
    t.string "scope"
    t.datetime "created_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.string "locale"
    t.index ["deleted_at"], name: "index_friendly_id_slugs_on_deleted_at"
    t.index ["locale"], name: "index_friendly_id_slugs_on_locale"
    t.index ["slug", "sluggable_type", "locale"], name: "index_friendly_id_slugs_on_slug_and_sluggable_type_and_locale"
    t.index ["slug", "sluggable_type", "scope", "locale"], name: "index_friendly_id_slugs_unique", unique: true
    t.index ["sluggable_id"], name: "index_friendly_id_slugs_on_sluggable_id"
    t.index ["sluggable_type"], name: "index_friendly_id_slugs_on_sluggable_type"
  end

  create_table "solid_cable_messages", force: :cascade do |t|
    t.binary "channel", null: false
    t.binary "payload", null: false
    t.datetime "created_at", null: false
    t.bigint "channel_hash", null: false
    t.index ["channel_hash"], name: "index_solid_cable_messages_on_channel_hash"
    t.index ["created_at"], name: "index_solid_cable_messages_on_created_at"
  end

  create_table "solid_cache_entries", force: :cascade do |t|
    t.binary "key", null: false
    t.binary "value", null: false
    t.datetime "created_at", null: false
    t.bigint "key_hash", null: false
    t.integer "byte_size", null: false
    t.index ["byte_size"], name: "index_solid_cache_entries_on_byte_size"
    t.index ["key_hash", "byte_size"], name: "index_solid_cache_entries_on_key_hash_and_byte_size"
    t.index ["key_hash"], name: "index_solid_cache_entries_on_key_hash", unique: true
  end

  create_table "solid_queue_batch_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.bigint "batch_id", null: false
    t.datetime "created_at", null: false
    t.index ["batch_id"], name: "index_solid_queue_batch_executions_on_batch_id"
    t.index ["job_id"], name: "index_solid_queue_batch_executions_on_job_id", unique: true
  end

  create_table "solid_queue_batches", force: :cascade do |t|
    t.string "active_job_batch_id"
    t.string "description"
    t.text "on_finish"
    t.text "on_success"
    t.text "on_failure"
    t.text "metadata"
    t.integer "total_jobs", default: 0, null: false
    t.integer "completed_jobs", default: 0, null: false
    t.integer "failed_jobs", default: 0, null: false
    t.datetime "enqueued_at"
    t.datetime "finished_at"
    t.datetime "failed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["active_job_batch_id"], name: "index_solid_queue_batches_on_active_job_batch_id", unique: true
    t.index ["finished_at"], name: "index_solid_queue_batches_on_finished_at"
  end

  create_table "solid_queue_blocked_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.string "queue_name", null: false
    t.integer "priority", default: 0, null: false
    t.string "concurrency_key", null: false
    t.datetime "expires_at", null: false
    t.datetime "created_at", null: false
    t.index ["concurrency_key", "priority", "job_id"], name: "index_solid_queue_blocked_executions_for_release"
    t.index ["expires_at", "concurrency_key"], name: "index_solid_queue_blocked_executions_for_maintenance"
    t.index ["job_id"], name: "index_solid_queue_blocked_executions_on_job_id", unique: true
  end

  create_table "solid_queue_claimed_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.bigint "process_id"
    t.datetime "created_at", null: false
    t.index ["job_id"], name: "index_solid_queue_claimed_executions_on_job_id", unique: true
    t.index ["process_id", "job_id"], name: "index_solid_queue_claimed_executions_on_process_id_and_job_id"
  end

  create_table "solid_queue_failed_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.text "error"
    t.datetime "created_at", null: false
    t.index ["job_id"], name: "index_solid_queue_failed_executions_on_job_id", unique: true
  end

  create_table "solid_queue_jobs", force: :cascade do |t|
    t.string "queue_name", null: false
    t.string "class_name", null: false
    t.text "arguments"
    t.integer "priority", default: 0, null: false
    t.string "active_job_id"
    t.datetime "scheduled_at"
    t.datetime "finished_at"
    t.string "concurrency_key"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "batch_id"
    t.index ["active_job_id"], name: "index_solid_queue_jobs_on_active_job_id"
    t.index ["batch_id"], name: "index_solid_queue_jobs_on_batch_id"
    t.index ["class_name"], name: "index_solid_queue_jobs_on_class_name"
    t.index ["finished_at"], name: "index_solid_queue_jobs_on_finished_at"
    t.index ["queue_name", "finished_at"], name: "index_solid_queue_jobs_for_filtering"
    t.index ["scheduled_at", "finished_at"], name: "index_solid_queue_jobs_for_alerting"
  end

  create_table "solid_queue_pauses", force: :cascade do |t|
    t.string "queue_name", null: false
    t.datetime "created_at", null: false
    t.index ["queue_name"], name: "index_solid_queue_pauses_on_queue_name", unique: true
  end

  create_table "solid_queue_processes", force: :cascade do |t|
    t.string "kind", null: false
    t.datetime "last_heartbeat_at", null: false
    t.bigint "supervisor_id"
    t.integer "pid", null: false
    t.string "hostname"
    t.text "metadata"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.index ["last_heartbeat_at"], name: "index_solid_queue_processes_on_last_heartbeat_at"
    t.index ["name", "supervisor_id"], name: "index_solid_queue_processes_on_name_and_supervisor_id", unique: true
    t.index ["supervisor_id"], name: "index_solid_queue_processes_on_supervisor_id"
  end

  create_table "solid_queue_ready_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.string "queue_name", null: false
    t.integer "priority", default: 0, null: false
    t.datetime "created_at", null: false
    t.index ["job_id"], name: "index_solid_queue_ready_executions_on_job_id", unique: true
    t.index ["priority", "job_id"], name: "index_solid_queue_poll_all"
    t.index ["queue_name", "priority", "job_id"], name: "index_solid_queue_poll_by_queue"
  end

  create_table "solid_queue_recurring_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.string "task_key", null: false
    t.datetime "run_at", null: false
    t.datetime "created_at", null: false
    t.index ["job_id"], name: "index_solid_queue_recurring_executions_on_job_id", unique: true
    t.index ["task_key", "run_at"], name: "index_solid_queue_recurring_executions_on_task_key_and_run_at", unique: true
  end

  create_table "solid_queue_recurring_tasks", force: :cascade do |t|
    t.string "key", null: false
    t.string "schedule", null: false
    t.string "command", limit: 2048
    t.string "class_name"
    t.text "arguments"
    t.string "queue_name"
    t.integer "priority", default: 0
    t.boolean "static", default: true, null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_solid_queue_recurring_tasks_on_key", unique: true
    t.index ["static"], name: "index_solid_queue_recurring_tasks_on_static"
  end

  create_table "solid_queue_scheduled_executions", force: :cascade do |t|
    t.bigint "job_id", null: false
    t.string "queue_name", null: false
    t.integer "priority", default: 0, null: false
    t.datetime "scheduled_at", null: false
    t.datetime "created_at", null: false
    t.index ["job_id"], name: "index_solid_queue_scheduled_executions_on_job_id", unique: true
    t.index ["scheduled_at", "priority", "job_id"], name: "index_solid_queue_dispatch_all"
  end

  create_table "solid_queue_semaphores", force: :cascade do |t|
    t.string "key", null: false
    t.integer "value", default: 1, null: false
    t.datetime "expires_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["expires_at"], name: "index_solid_queue_semaphores_on_expires_at"
    t.index ["key", "value"], name: "index_solid_queue_semaphores_on_key_and_value"
    t.index ["key"], name: "index_solid_queue_semaphores_on_key", unique: true
  end

  create_table "spree_activities", force: :cascade do |t|
    t.string "subject_type", null: false
    t.bigint "subject_id", null: false
    t.string "kind", null: false
    t.string "category", null: false
    t.string "actor_type"
    t.bigint "actor_id"
    t.bigint "order_change_id"
    t.text "body"
    t.jsonb "details"
    t.datetime "created_at", null: false
    t.datetime "edited_at"
    t.index ["actor_type", "actor_id"], name: "index_spree_activities_on_actor"
    t.index ["order_change_id"], name: "index_spree_activities_on_order_change_id"
    t.index ["subject_type", "subject_id", "created_at"], name: "index_spree_activities_on_subject_and_created_at"
  end

  create_table "spree_addresses", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "address1"
    t.string "address2"
    t.string "city"
    t.string "postal_code"
    t.string "phone"
    t.string "state_name"
    t.string "alternative_phone"
    t.string "company"
    t.bigint "state_id"
    t.bigint "country_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at", precision: nil
    t.string "label"
    t.jsonb "metadata"
    t.boolean "quick_checkout", default: false
    t.decimal "latitude"
    t.decimal "longitude"
    t.string "country_code"
    t.string "state_code"
    t.string "owner_type"
    t.bigint "owner_id"
    t.index ["country_code"], name: "index_spree_addresses_on_country_code"
    t.index ["country_id"], name: "index_spree_addresses_on_country_id"
    t.index ["deleted_at"], name: "index_spree_addresses_on_deleted_at"
    t.index ["first_name"], name: "index_addresses_on_first_name"
    t.index ["last_name"], name: "index_addresses_on_last_name"
    t.index ["owner_type", "owner_id"], name: "index_spree_addresses_on_owner"
    t.index ["quick_checkout"], name: "index_spree_addresses_on_quick_checkout"
    t.index ["state_id"], name: "index_spree_addresses_on_state_id"
  end

  create_table "spree_adjustments", force: :cascade do |t|
    t.string "source_type"
    t.bigint "source_id"
    t.string "adjustable_type"
    t.bigint "adjustable_id"
    t.decimal "amount", precision: 19, scale: 4
    t.string "label"
    t.boolean "mandatory"
    t.boolean "eligible", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "state"
    t.bigint "order_id", null: false
    t.boolean "included", default: false
    t.index ["adjustable_id", "adjustable_type"], name: "index_spree_adjustments_on_adjustable_id_and_adjustable_type"
    t.index ["adjustable_type", "adjustable_id", "source_type"], name: "index_spree_adjustments_on_adjustable_and_source_type"
    t.index ["amount"], name: "index_spree_adjustments_on_amount"
    t.index ["eligible"], name: "index_spree_adjustments_on_eligible"
    t.index ["order_id", "eligible", "source_type"], name: "index_spree_adjustments_on_order_eligible_source_type"
    t.index ["order_id", "state"], name: "index_spree_adjustments_on_order_id_and_state"
    t.index ["order_id"], name: "index_spree_adjustments_on_order_id"
    t.index ["source_id", "source_type"], name: "index_spree_adjustments_on_source_id_and_source_type"
    t.index ["source_type"], name: "index_spree_adjustments_on_source_type"
  end

  create_table "spree_admin_users", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest"
    t.string "first_name"
    t.string "last_name"
    t.string "selected_locale"
    t.integer "failed_attempts"
    t.datetime "locked_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deactivated_at"
    t.datetime "last_active_at"
    t.index ["email"], name: "index_spree_admin_users_on_email", unique: true
  end

  create_table "spree_allowed_origins", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "origin", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "origin"], name: "index_spree_allowed_origins_on_store_id_and_origin", unique: true
    t.index ["store_id"], name: "index_spree_allowed_origins_on_store_id"
  end

  create_table "spree_api_keys", force: :cascade do |t|
    t.string "name", null: false
    t.string "key_type", null: false
    t.string "token"
    t.bigint "store_id", null: false
    t.string "created_by_type"
    t.bigint "created_by_id"
    t.datetime "last_used_at"
    t.datetime "revoked_at"
    t.string "revoked_by_type"
    t.bigint "revoked_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "token_digest"
    t.string "token_prefix"
    t.jsonb "scopes"
    t.bigint "channel_id"
    t.string "created_by_ip_address"
    t.boolean "server_side", default: true, null: false
    t.index ["channel_id"], name: "index_spree_api_keys_on_channel_id"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_api_keys_on_created_by"
    t.index ["key_type"], name: "index_spree_api_keys_on_key_type"
    t.index ["revoked_by_type", "revoked_by_id"], name: "index_spree_api_keys_on_revoked_by"
    t.index ["store_id", "key_type"], name: "index_spree_api_keys_on_store_id_and_key_type"
    t.index ["store_id"], name: "index_spree_api_keys_on_store_id"
    t.index ["token"], name: "index_spree_api_keys_on_token", unique: true, where: "(token IS NOT NULL)"
    t.index ["token_digest"], name: "index_spree_api_keys_on_token_digest", unique: true
  end

  create_table "spree_business_entities", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "address_id"
    t.string "name", null: false
    t.string "registration_number"
    t.boolean "default", default: false, null: false
    t.jsonb "preferences"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["address_id"], name: "index_spree_business_entities_on_address_id"
    t.index ["store_id", "default"], name: "index_spree_business_entities_on_store_id_and_default"
  end

  create_table "spree_calculators", force: :cascade do |t|
    t.string "type"
    t.string "calculable_type"
    t.bigint "calculable_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at", precision: nil
    t.jsonb "preferences"
    t.index ["calculable_id", "calculable_type"], name: "index_spree_calculators_on_calculable_id_and_calculable_type"
    t.index ["deleted_at"], name: "index_spree_calculators_on_deleted_at"
    t.index ["id", "type"], name: "index_spree_calculators_on_id_and_type"
  end

  create_table "spree_carts", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "market_id", null: false
    t.bigint "channel_id", null: false
    t.bigint "customer_id"
    t.string "currency", null: false
    t.string "locale", null: false
    t.string "email"
    t.bigint "ship_address_id"
    t.bigint "bill_address_id"
    t.boolean "accept_marketing"
    t.text "customer_note"
    t.string "last_ip_address"
    t.string "token", null: false
    t.integer "lock_version", default: 0
    t.datetime "completed_at"
    t.datetime "completing_at"
    t.string "coupon_code"
    t.bigint "gift_card_id"
    t.bigint "preferred_stock_location_id"
    t.decimal "item_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "adjustment_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "taxable_adjustment_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "non_taxable_adjustment_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "discount_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "fee_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "delivery_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "total", precision: 19, scale: 4, default: "0.0"
    t.decimal "payment_total", precision: 19, scale: 4, default: "0.0"
    t.integer "total_quantity", default: 0
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "company_id"
    t.string "po_number"
    t.index ["channel_id"], name: "index_spree_carts_on_channel_id"
    t.index ["company_id"], name: "index_spree_carts_on_company_id"
    t.index ["completed_at"], name: "index_spree_carts_on_completed_at"
    t.index ["customer_id"], name: "index_spree_carts_on_customer_id"
    t.index ["gift_card_id"], name: "index_spree_carts_on_gift_card_id"
    t.index ["market_id"], name: "index_spree_carts_on_market_id"
    t.index ["store_id", "created_at"], name: "index_spree_carts_on_store_id_and_created_at"
    t.index ["store_id"], name: "index_spree_carts_on_store_id"
    t.index ["token"], name: "index_spree_carts_on_token", unique: true
    t.index ["updated_at"], name: "index_spree_carts_on_updated_at"
  end

  create_table "spree_catalog_assignments", force: :cascade do |t|
    t.bigint "catalog_id", null: false
    t.string "assignable_type", null: false
    t.bigint "assignable_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["assignable_type", "assignable_id"], name: "index_spree_catalog_assignments_on_assignable"
    t.index ["catalog_id", "assignable_type", "assignable_id"], name: "idx_catalog_assignments_uniqueness", unique: true
    t.index ["catalog_id"], name: "index_spree_catalog_assignments_on_catalog_id"
  end

  create_table "spree_catalog_order_minimums", force: :cascade do |t|
    t.bigint "catalog_id", null: false
    t.string "currency", null: false
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["catalog_id", "currency"], name: "idx_catalog_order_minimums_on_catalog_and_currency", unique: true
  end

  create_table "spree_catalog_products", force: :cascade do |t|
    t.bigint "catalog_id", null: false
    t.bigint "product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["catalog_id", "product_id"], name: "idx_catalog_products_on_catalog_and_product", unique: true
    t.index ["catalog_id"], name: "index_spree_catalog_products_on_catalog_id"
    t.index ["product_id"], name: "index_spree_catalog_products_on_product_id"
  end

  create_table "spree_catalog_quantity_rules", force: :cascade do |t|
    t.bigint "catalog_id", null: false
    t.bigint "variant_id", null: false
    t.integer "minimum_order_quantity"
    t.integer "order_multiple"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["catalog_id", "variant_id"], name: "idx_catalog_quantity_rules_on_catalog_and_variant", unique: true
    t.index ["variant_id"], name: "index_spree_catalog_quantity_rules_on_variant_id"
  end

  create_table "spree_catalogs", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.boolean "active", default: false, null: false
    t.integer "position"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.integer "minimum_order_quantity"
    t.integer "order_multiple"
    t.datetime "deleted_at"
    t.index ["deleted_at"], name: "index_spree_catalogs_on_deleted_at"
    t.index ["store_id"], name: "index_spree_catalogs_on_store_id"
  end

  create_table "spree_categories", force: :cascade do |t|
    t.bigint "parent_id"
    t.integer "position", default: 0
    t.string "name", null: false
    t.string "permalink"
    t.bigint "taxonomy_id"
    t.bigint "lft"
    t.bigint "rgt"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "meta_title"
    t.string "meta_description"
    t.string "meta_keywords"
    t.integer "depth"
    t.boolean "hide_from_nav", default: false
    t.jsonb "metadata"
    t.string "pretty_name"
    t.string "rules_match_policy", default: "all", null: false
    t.string "sort_order", default: "manual", null: false
    t.boolean "automatic", default: false, null: false
    t.integer "children_count", default: 0, null: false
    t.bigint "store_id"
    t.integer "products_count", default: 0, null: false
    t.index ["children_count"], name: "index_spree_categories_on_children_count"
    t.index ["lft"], name: "index_spree_categories_on_lft"
    t.index ["name"], name: "index_spree_categories_on_name"
    t.index ["parent_id"], name: "index_taxons_on_parent_id"
    t.index ["permalink", "store_id"], name: "index_spree_categories_on_permalink_and_store_id", unique: true
    t.index ["permalink"], name: "index_taxons_on_permalink"
    t.index ["position"], name: "index_spree_categories_on_position"
    t.index ["pretty_name"], name: "index_spree_categories_on_pretty_name"
    t.index ["products_count"], name: "index_spree_categories_on_products_count"
    t.index ["rgt"], name: "index_spree_categories_on_rgt"
    t.index ["store_id"], name: "index_spree_categories_on_store_id"
    t.index ["taxonomy_id"], name: "index_taxons_on_taxonomy_id"
  end

  create_table "spree_category_publications", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.bigint "channel_id", null: false
    t.datetime "published_at"
    t.datetime "unpublished_at"
    t.boolean "announced", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announced", "unpublished_at", "published_at"], name: "index_spree_category_publications_on_announcement"
    t.index ["category_id", "channel_id"], name: "index_spree_category_publications_on_category_and_channel", unique: true
    t.index ["channel_id"], name: "index_spree_category_publications_on_channel_id"
  end

  create_table "spree_category_translations", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "locale", null: false
    t.bigint "spree_category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "meta_title"
    t.string "meta_description"
    t.string "meta_keywords"
    t.string "permalink"
    t.string "pretty_name"
    t.index ["locale"], name: "index_spree_category_translations_on_locale"
    t.index ["pretty_name"], name: "index_spree_category_translations_on_pretty_name"
    t.index ["spree_category_id", "locale"], name: "idx_on_spree_category_id_locale_5fb02d0070", unique: true
  end

  create_table "spree_channel_stock_locations", force: :cascade do |t|
    t.bigint "channel_id", null: false
    t.bigint "stock_location_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["channel_id", "stock_location_id"], name: "idx_channel_stock_locations_uniqueness", unique: true
    t.index ["channel_id"], name: "index_spree_channel_stock_locations_on_channel_id"
    t.index ["stock_location_id"], name: "index_spree_channel_stock_locations_on_stock_location_id"
  end

  create_table "spree_channels", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "code", null: false
    t.boolean "active", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "default", default: false, null: false
    t.bigint "default_catalog_id"
    t.jsonb "preferences"
    t.index ["default_catalog_id"], name: "index_spree_channels_on_default_catalog_id"
    t.index ["store_id", "code"], name: "index_spree_channels_on_store_id_and_code", unique: true
    t.index ["store_id"], name: "index_spree_channels_default_per_store", unique: true, where: "(\"default\" = true)"
    t.index ["store_id"], name: "index_spree_channels_on_store_id"
  end

  create_table "spree_claim_line_items", force: :cascade do |t|
    t.bigint "claim_id", null: false
    t.bigint "line_item_id", null: false
    t.bigint "variant_id", null: false
    t.bigint "replacement_variant_id"
    t.integer "quantity", default: 1, null: false
    t.boolean "send_replacement", default: false, null: false
    t.decimal "refund_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.index ["claim_id"], name: "index_spree_claim_line_items_on_claim_id"
    t.index ["line_item_id"], name: "index_spree_claim_line_items_on_line_item_id"
    t.index ["replacement_variant_id"], name: "index_spree_claim_line_items_on_replacement_variant_id"
    t.index ["variant_id"], name: "index_spree_claim_line_items_on_variant_id"
  end

  create_table "spree_claim_reasons", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "store_id", null: false
    t.boolean "active", default: true, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "name"], name: "index_spree_claim_reasons_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_claim_reasons_on_store_id"
  end

  create_table "spree_claims", force: :cascade do |t|
    t.string "number", null: false
    t.bigint "store_id", null: false
    t.bigint "order_id", null: false
    t.bigint "reason_id"
    t.bigint "created_by_id"
    t.string "status", null: false
    t.string "resolution"
    t.text "memo"
    t.datetime "approved_at"
    t.datetime "resolved_at"
    t.datetime "denied_at"
    t.datetime "canceled_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "created_by_type"
    t.index ["created_by_id"], name: "index_spree_claims_on_created_by_id"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_claims_on_created_by_actor"
    t.index ["number"], name: "index_spree_claims_on_number", unique: true
    t.index ["order_id"], name: "index_spree_claims_on_order_id"
    t.index ["reason_id"], name: "index_spree_claims_on_reason_id"
    t.index ["status"], name: "index_spree_claims_on_status"
    t.index ["store_id"], name: "index_spree_claims_on_store_id"
  end

  create_table "spree_collection_exclusions", force: :cascade do |t|
    t.bigint "collection_id", null: false
    t.bigint "product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["collection_id", "product_id"], name: "index_spree_collection_exclusions_on_collection_and_product", unique: true
    t.index ["product_id"], name: "index_spree_collection_exclusions_on_product_id"
  end

  create_table "spree_collection_publications", force: :cascade do |t|
    t.bigint "collection_id", null: false
    t.bigint "channel_id", null: false
    t.datetime "published_at"
    t.datetime "unpublished_at"
    t.boolean "announced", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["announced", "unpublished_at", "published_at"], name: "index_spree_collection_publications_on_announcement"
    t.index ["channel_id"], name: "index_spree_collection_publications_on_channel_id"
    t.index ["collection_id", "channel_id"], name: "index_spree_collection_publications_on_collection_and_channel", unique: true
  end

  create_table "spree_collection_rules", force: :cascade do |t|
    t.bigint "collection_id", null: false
    t.string "type", null: false
    t.string "value"
    t.string "match_policy", default: "is_equal_to", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "preferences"
    t.index ["collection_id", "type"], name: "index_spree_collection_rules_on_collection_id_and_type"
    t.index ["collection_id"], name: "index_spree_collection_rules_on_collection_id"
  end

  create_table "spree_collection_translations", force: :cascade do |t|
    t.string "name"
    t.string "permalink"
    t.string "meta_title"
    t.string "meta_description"
    t.string "meta_keywords"
    t.string "locale", null: false
    t.bigint "spree_collection_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.index ["locale"], name: "index_spree_collection_translations_on_locale"
    t.index ["spree_collection_id", "locale"], name: "index_collection_translations_on_collection_and_locale", unique: true
  end

  create_table "spree_collections", force: :cascade do |t|
    t.string "name", null: false
    t.string "permalink"
    t.boolean "automatic", default: false, null: false
    t.string "rules_match_policy", default: "all", null: false
    t.string "sort_order", default: "manual", null: false
    t.integer "position"
    t.integer "products_count", default: 0, null: false
    t.bigint "store_id", null: false
    t.string "meta_title"
    t.string "meta_description"
    t.string "meta_keywords"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "description"
    t.index ["store_id", "permalink"], name: "index_spree_collections_on_store_id_and_permalink", unique: true
    t.index ["store_id"], name: "index_spree_collections_on_store_id"
  end

  create_table "spree_commission_lines", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "seller_id", null: false
    t.bigint "line_item_id"
    t.bigint "fulfillment_id"
    t.bigint "commission_rate_id"
    t.decimal "rate", precision: 8, scale: 5, default: "0.0", null: false
    t.string "kind", null: false
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "tax_rate", precision: 8, scale: 5, default: "0.0", null: false
    t.decimal "total", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency", null: false
    t.string "taxability_reason"
    t.string "country_code"
    t.string "state_code"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["commission_rate_id"], name: "index_spree_commission_lines_on_commission_rate_id"
    t.index ["country_code", "state_code"], name: "index_spree_commission_lines_on_country_code_and_state_code"
    t.index ["fulfillment_id"], name: "index_commission_lines_on_fulfillment", unique: true
    t.index ["line_item_id"], name: "index_commission_lines_on_line_item", unique: true
    t.index ["order_id"], name: "index_spree_commission_lines_on_order_id"
    t.index ["seller_id", "created_at"], name: "index_spree_commission_lines_on_seller_id_and_created_at"
    t.index ["seller_id"], name: "index_spree_commission_lines_on_seller_id"
    t.index ["taxability_reason"], name: "index_spree_commission_lines_on_taxability_reason"
    t.check_constraint "(line_item_id IS NULL) <> (fulfillment_id IS NULL)", name: "chk_spree_commission_lines_one_subject"
  end

  create_table "spree_commission_rate_values", force: :cascade do |t|
    t.bigint "commission_rate_id", null: false
    t.string "currency", null: false
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "min_amount", precision: 19, scale: 4
    t.decimal "max_amount", precision: 19, scale: 4
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["commission_rate_id", "currency"], name: "index_commission_rate_values_on_rate_and_currency", unique: true, where: "(deleted_at IS NULL)"
    t.index ["commission_rate_id"], name: "index_spree_commission_rate_values_on_commission_rate_id"
    t.index ["deleted_at"], name: "index_spree_commission_rate_values_on_deleted_at"
  end

  create_table "spree_commission_rates", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "code"
    t.boolean "enabled", default: true, null: false
    t.integer "position", default: 0, null: false
    t.string "kind", null: false
    t.decimal "value", precision: 10, scale: 5, default: "0.0", null: false
    t.boolean "tax_inclusive", default: false, null: false
    t.boolean "include_shipping", default: false, null: false
    t.decimal "commission_tax_rate", precision: 8, scale: 5
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["deleted_at"], name: "index_spree_commission_rates_on_deleted_at"
    t.index ["store_id", "code"], name: "index_spree_commission_rates_on_store_id_and_code", unique: true, where: "(deleted_at IS NULL)"
    t.index ["store_id", "enabled", "position"], name: "idx_on_store_id_enabled_position_2e416afa00"
    t.index ["store_id"], name: "index_spree_commission_rates_on_store_id"
  end

  create_table "spree_commission_rule_products", force: :cascade do |t|
    t.bigint "commission_rule_id", null: false
    t.bigint "product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["commission_rule_id", "product_id"], name: "index_commission_rule_products_on_rule_and_product", unique: true, where: "(deleted_at IS NULL)"
    t.index ["commission_rule_id"], name: "index_spree_commission_rule_products_on_commission_rule_id"
    t.index ["deleted_at"], name: "index_spree_commission_rule_products_on_deleted_at"
    t.index ["product_id"], name: "index_spree_commission_rule_products_on_product_id"
  end

  create_table "spree_commission_rules", force: :cascade do |t|
    t.bigint "commission_rate_id", null: false
    t.string "type", null: false
    t.jsonb "preferences"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["commission_rate_id", "type"], name: "index_commission_rules_on_rate_and_type", unique: true, where: "(deleted_at IS NULL)"
    t.index ["commission_rate_id"], name: "index_spree_commission_rules_on_commission_rate_id"
    t.index ["deleted_at"], name: "index_spree_commission_rules_on_deleted_at"
  end

  create_table "spree_companies", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "parent_id"
    t.string "name", null: false
    t.string "kind", null: false
    t.jsonb "metadata"
    t.bigint "default_bill_address_id"
    t.bigint "default_ship_address_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "po_number_required", default: false, null: false
    t.index ["parent_id"], name: "index_spree_companies_on_parent_id"
    t.index ["store_id"], name: "index_spree_companies_on_store_id"
  end

  create_table "spree_company_invitations", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.bigint "inviter_id"
    t.bigint "customer_id"
    t.string "email", null: false
    t.string "token", null: false
    t.datetime "expires_at", null: false
    t.datetime "accepted_at"
    t.datetime "revoked_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id", "email"], name: "index_spree_company_invitations_on_company_id_and_email"
    t.index ["company_id"], name: "index_spree_company_invitations_on_company_id"
    t.index ["customer_id"], name: "index_spree_company_invitations_on_customer_id"
    t.index ["inviter_id"], name: "index_spree_company_invitations_on_inviter_id"
    t.index ["token"], name: "index_spree_company_invitations_on_token", unique: true
  end

  create_table "spree_company_memberships", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.bigint "customer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id", "customer_id"], name: "idx_company_memberships_on_company_and_customer", unique: true
    t.index ["company_id"], name: "index_spree_company_memberships_on_company_id"
    t.index ["customer_id"], name: "index_spree_company_memberships_on_customer_id"
  end

  create_table "spree_consent_records", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "owner_type", null: false
    t.bigint "owner_id", null: false
    t.string "purpose", null: false
    t.string "source", null: false
    t.boolean "accepted", default: true, null: false
    t.string "email"
    t.string "ip_address"
    t.string "user_agent"
    t.jsonb "documents"
    t.datetime "recorded_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "lower((email)::text)", name: "index_spree_consent_records_on_lower_email"
    t.index ["owner_type", "owner_id"], name: "index_spree_consent_records_on_owner"
    t.index ["store_id", "purpose", "recorded_at"], name: "index_spree_consent_records_on_store_purpose_recorded"
    t.index ["store_id"], name: "index_spree_consent_records_on_store_id"
  end

  create_table "spree_consolidated_metadata_tables", force: :cascade do |t|
    t.string "table_name", null: false
  end

  create_table "spree_converted_preference_tables", force: :cascade do |t|
    t.string "table_name", null: false
  end

  create_table "spree_countries", force: :cascade do |t|
    t.string "iso_name"
    t.string "iso", null: false
    t.string "iso3", null: false
    t.string "name"
    t.integer "numcode"
    t.boolean "states_required", default: false
    t.datetime "updated_at", precision: nil
    t.boolean "zipcode_required", default: true
    t.datetime "created_at", precision: nil
    t.index ["iso"], name: "index_spree_countries_on_iso", unique: true
    t.index ["iso3"], name: "index_spree_countries_on_iso3", unique: true
    t.index ["iso_name"], name: "index_spree_countries_on_iso_name", unique: true
    t.index ["name"], name: "index_spree_countries_on_name", unique: true
  end

  create_table "spree_coupon_codes", force: :cascade do |t|
    t.string "code"
    t.bigint "promotion_id"
    t.bigint "order_id"
    t.integer "state", default: 0, null: false
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "cart_id"
    t.index ["cart_id"], name: "index_spree_coupon_codes_on_cart_id"
    t.index ["code"], name: "index_spree_coupon_codes_on_code", unique: true
    t.index ["deleted_at"], name: "index_spree_coupon_codes_on_deleted_at"
    t.index ["order_id"], name: "index_spree_coupon_codes_on_order_id"
    t.index ["promotion_id"], name: "index_spree_coupon_codes_on_promotion_id"
    t.index ["state"], name: "index_spree_coupon_codes_on_state"
  end

  create_table "spree_credit_cards", force: :cascade do |t|
    t.string "month"
    t.string "year"
    t.string "cc_type"
    t.string "last_digits"
    t.bigint "address_id"
    t.string "gateway_customer_profile_id"
    t.string "gateway_payment_profile_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.bigint "customer_id"
    t.bigint "payment_method_id"
    t.boolean "default", default: false, null: false
    t.datetime "deleted_at", precision: nil
    t.jsonb "metadata"
    t.bigint "gateway_customer_id"
    t.string "fingerprint"
    t.index ["address_id"], name: "index_spree_credit_cards_on_address_id"
    t.index ["customer_id", "payment_method_id", "fingerprint", "month", "year"], name: "index_spree_credit_cards_unique_fingerprint", unique: true, where: "((fingerprint IS NOT NULL) AND (deleted_at IS NULL))"
    t.index ["customer_id"], name: "index_spree_credit_cards_on_customer_id"
    t.index ["deleted_at"], name: "index_spree_credit_cards_on_deleted_at"
    t.index ["gateway_customer_id"], name: "index_spree_credit_cards_on_gateway_customer_id"
    t.index ["payment_method_id"], name: "index_spree_credit_cards_on_payment_method_id"
  end

  create_table "spree_custom_domains", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "url", null: false
    t.boolean "status", default: false
    t.boolean "default", default: false, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id"], name: "index_spree_custom_domains_on_store_id"
    t.index ["url"], name: "index_spree_custom_domains_on_url", unique: true
  end

  create_table "spree_custom_field_choice_translations", force: :cascade do |t|
    t.string "label"
    t.string "locale", null: false
    t.bigint "spree_custom_field_choice_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_custom_field_choice_translations_on_locale"
    t.index ["spree_custom_field_choice_id", "locale"], name: "index_custom_field_choice_translations_on_choice_and_locale", unique: true
  end

  create_table "spree_custom_field_choices", force: :cascade do |t|
    t.bigint "custom_field_definition_id", null: false
    t.string "value", null: false
    t.string "label"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["custom_field_definition_id", "position"], name: "index_custom_field_choices_on_definition_and_position"
  end

  create_table "spree_custom_field_definition_translations", force: :cascade do |t|
    t.string "label"
    t.string "locale", null: false
    t.bigint "spree_custom_field_definition_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_custom_field_definition_translations_on_locale"
    t.index ["spree_custom_field_definition_id", "locale"], name: "index_custom_field_definition_translations_on_def_and_locale", unique: true
  end

  create_table "spree_custom_field_definitions", force: :cascade do |t|
    t.string "namespace", null: false
    t.string "key", null: false
    t.string "label", null: false
    t.string "field_type", null: false
    t.string "resource_type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "searchable"
    t.boolean "sortable"
    t.boolean "storefront_visible", default: false, null: false
    t.bigint "store_id", null: false
    t.string "filter_key", null: false
    t.jsonb "validations"
    t.boolean "collection_condition", default: false, null: false
    t.boolean "storefront_writable", default: false, null: false
    t.index ["namespace", "key"], name: "index_spree_custom_field_definitions_on_namespace_and_key"
    t.index ["resource_type"], name: "index_spree_custom_field_definitions_on_resource_type"
    t.index ["store_id", "resource_type", "filter_key"], name: "index_custom_field_definitions_on_store_and_filter_key", unique: true
    t.index ["store_id", "resource_type", "namespace", "key"], name: "index_custom_field_definitions_on_store_and_key", unique: true
    t.index ["store_id"], name: "index_spree_custom_field_definitions_on_store_id"
  end

  create_table "spree_custom_field_translations", force: :cascade do |t|
    t.text "value"
    t.string "locale", null: false
    t.bigint "spree_custom_field_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_custom_field_translations_on_locale"
    t.index ["spree_custom_field_id", "locale"], name: "index_custom_field_translations_on_custom_field_and_locale", unique: true
  end

  create_table "spree_custom_fields", force: :cascade do |t|
    t.string "type", null: false
    t.string "resource_type", null: false
    t.bigint "resource_id", null: false
    t.bigint "custom_field_definition_id", null: false
    t.text "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["custom_field_definition_id"], name: "index_spree_custom_fields_on_custom_field_definition_id"
    t.index ["resource_type", "resource_id", "custom_field_definition_id"], name: "index_custom_fields_on_resource_and_definition", unique: true
    t.index ["resource_type", "resource_id"], name: "index_spree_metafields_on_resource"
    t.index ["type"], name: "index_spree_custom_fields_on_type"
  end

  create_table "spree_customer_group_users", force: :cascade do |t|
    t.bigint "customer_group_id", null: false
    t.string "customer_type", null: false
    t.bigint "customer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_group_id", "customer_id", "customer_type"], name: "index_spree_customer_group_users_unique", unique: true
    t.index ["customer_group_id"], name: "index_spree_customer_group_users_on_customer_group_id"
    t.index ["customer_type", "customer_id"], name: "index_spree_customer_group_users_on_user"
  end

  create_table "spree_customer_groups", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["deleted_at"], name: "index_spree_customer_groups_on_deleted_at"
    t.index ["store_id", "name"], name: "index_spree_customer_groups_on_store_id_and_name", unique: true, where: "(deleted_at IS NULL)"
    t.index ["store_id"], name: "index_spree_customer_groups_on_store_id"
  end

  create_table "spree_customer_returns", force: :cascade do |t|
    t.string "number"
    t.bigint "stock_location_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "store_id"
    t.jsonb "metadata"
    t.index ["number"], name: "index_spree_customer_returns_on_number", unique: true
    t.index ["stock_location_id"], name: "index_spree_customer_returns_on_stock_location_id"
    t.index ["store_id"], name: "index_spree_customer_returns_on_store_id"
  end

  create_table "spree_customers", force: :cascade do |t|
    t.string "email", null: false
    t.string "password_digest"
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.string "selected_locale"
    t.boolean "accepts_email_marketing", null: false
    t.bigint "bill_address_id"
    t.bigint "ship_address_id"
    t.integer "failed_attempts"
    t.datetime "locked_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "internal_note"
    t.datetime "email_marketing_consent_updated_at"
    t.string "email_marketing_consent_source"
    t.datetime "anonymized_at"
    t.index ["accepts_email_marketing"], name: "index_spree_customers_on_accepts_email_marketing"
    t.index ["anonymized_at"], name: "index_spree_customers_on_anonymized_at"
    t.index ["bill_address_id"], name: "index_spree_customers_on_bill_address_id"
    t.index ["email"], name: "index_spree_customers_on_email", unique: true
    t.index ["ship_address_id"], name: "index_spree_customers_on_ship_address_id"
  end

  create_table "spree_data_feeds", force: :cascade do |t|
    t.bigint "store_id"
    t.string "name"
    t.string "type"
    t.string "slug"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "name"], name: "index_spree_data_feeds_on_store_id_and_name", unique: true
    t.index ["store_id", "slug", "type"], name: "index_spree_data_feeds_on_store_id_and_slug_and_type"
    t.index ["store_id", "slug"], name: "index_spree_data_feeds_on_store_id_and_slug", unique: true
    t.index ["store_id"], name: "index_spree_data_feeds_on_store_id"
  end

  create_table "spree_data_requests", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "customer_id", null: false
    t.string "number", null: false
    t.string "download_token"
    t.string "kind", null: false
    t.string "status", null: false
    t.string "email", null: false
    t.datetime "requested_at", null: false
    t.datetime "completed_at"
    t.datetime "expires_at"
    t.text "error_message"
    t.bigint "requested_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "kind", "status"], name: "index_spree_data_requests_on_customer_kind_status"
    t.index ["customer_id"], name: "index_spree_data_requests_on_customer_id"
    t.index ["download_token"], name: "index_spree_data_requests_on_download_token", unique: true
    t.index ["requested_by_id"], name: "index_spree_data_requests_on_requested_by_id"
    t.index ["store_id", "number"], name: "index_spree_data_requests_on_store_id_and_number", unique: true
    t.index ["store_id"], name: "index_spree_data_requests_on_store_id"
  end

  create_table "spree_deliveries", force: :cascade do |t|
    t.string "owner_type", null: false
    t.bigint "owner_id", null: false
    t.bigint "store_id", null: false
    t.bigint "shipping_label_id"
    t.string "tracking_number", null: false
    t.string "tracking_url"
    t.string "carrier"
    t.string "service"
    t.string "status", null: false
    t.datetime "estimated_delivery_at"
    t.datetime "delivered_at"
    t.jsonb "details"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["owner_type", "owner_id", "tracking_number"], name: "index_spree_deliveries_on_owner_and_tracking_number", unique: true
    t.index ["owner_type", "owner_id"], name: "index_spree_deliveries_on_owner"
    t.index ["shipping_label_id"], name: "index_spree_deliveries_on_shipping_label_id", unique: true
    t.index ["store_id", "tracking_number"], name: "index_spree_deliveries_on_store_id_and_tracking_number"
    t.index ["store_id"], name: "index_spree_deliveries_on_store_id"
  end

  create_table "spree_delivery_method_rule_products", force: :cascade do |t|
    t.bigint "delivery_method_rule_id", null: false
    t.bigint "product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_method_rule_id", "product_id"], name: "idx_delivery_method_rule_products_uniqueness", unique: true
    t.index ["product_id"], name: "index_spree_delivery_method_rule_products_on_product_id"
  end

  create_table "spree_delivery_method_rules", force: :cascade do |t|
    t.string "type", null: false
    t.bigint "delivery_method_id", null: false
    t.boolean "active"
    t.jsonb "preferences"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_method_id", "type"], name: "idx_delivery_method_rules_uniqueness", unique: true
    t.index ["delivery_method_id"], name: "index_spree_delivery_method_rules_on_delivery_method_id"
  end

  create_table "spree_delivery_method_services", force: :cascade do |t|
    t.bigint "delivery_method_id", null: false
    t.string "carrier", null: false
    t.string "service", null: false
    t.string "label"
    t.decimal "markup_flat", precision: 19, scale: 4
    t.decimal "markup_percent", precision: 8, scale: 2
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_method_id", "carrier", "service"], name: "idx_delivery_method_services_uniqueness", unique: true
    t.index ["delivery_method_id"], name: "index_spree_delivery_method_services_on_delivery_method_id"
  end

  create_table "spree_delivery_method_stock_locations", force: :cascade do |t|
    t.bigint "delivery_method_id", null: false
    t.bigint "stock_location_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_method_id", "stock_location_id"], name: "idx_delivery_method_stock_locations_uniqueness", unique: true
    t.index ["stock_location_id"], name: "idx_on_stock_location_id_74b70de887"
  end

  create_table "spree_delivery_methods", force: :cascade do |t|
    t.string "name"
    t.string "display_on"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "tracking_url"
    t.string "admin_name"
    t.bigint "tax_category_id"
    t.string "code"
    t.jsonb "metadata"
    t.integer "estimated_transit_business_days_min"
    t.integer "estimated_transit_business_days_max"
    t.boolean "storefront_visible", default: true, null: false
    t.string "fulfillment_provider"
    t.string "pickup_point_provider"
    t.bigint "store_id"
    t.string "rate_provider"
    t.decimal "markup_flat", precision: 19, scale: 4, default: "0.0"
    t.decimal "markup_percent", precision: 8, scale: 2, default: "0.0"
    t.bigint "delivery_profile_id"
    t.bigint "delivery_origin_group_id"
    t.bigint "delivery_zone_id"
    t.bigint "seller_id"
    t.boolean "available_to_sellers", default: false, null: false
    t.index ["deleted_at"], name: "index_spree_delivery_methods_on_deleted_at"
    t.index ["delivery_origin_group_id"], name: "index_spree_delivery_methods_on_delivery_origin_group_id"
    t.index ["delivery_profile_id"], name: "index_spree_delivery_methods_on_delivery_profile_id"
    t.index ["delivery_zone_id"], name: "index_spree_delivery_methods_on_delivery_zone_id"
    t.index ["seller_id"], name: "index_spree_delivery_methods_on_seller_id"
    t.index ["store_id"], name: "index_spree_delivery_methods_on_store_id"
    t.index ["tax_category_id"], name: "index_spree_delivery_methods_on_tax_category_id"
  end

  create_table "spree_delivery_origin_group_locations", force: :cascade do |t|
    t.bigint "delivery_origin_group_id", null: false
    t.bigint "stock_location_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_origin_group_id", "stock_location_id"], name: "idx_delivery_origin_group_locations_uniqueness", unique: true
    t.index ["delivery_origin_group_id"], name: "idx_on_delivery_origin_group_id_01bd160cac"
    t.index ["stock_location_id"], name: "idx_on_stock_location_id_7029c947c2"
  end

  create_table "spree_delivery_origin_groups", force: :cascade do |t|
    t.bigint "delivery_profile_id", null: false
    t.string "name"
    t.integer "position", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_profile_id"], name: "index_spree_delivery_origin_groups_on_delivery_profile_id"
  end

  create_table "spree_delivery_profiles", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "store_id"
    t.boolean "default", default: false, null: false
    t.string "type"
    t.integer "position", default: 0
    t.index ["name"], name: "index_spree_delivery_profiles_on_name"
    t.index ["store_id"], name: "index_spree_delivery_profiles_on_store_id"
    t.index ["type"], name: "index_spree_delivery_profiles_on_type"
  end

  create_table "spree_delivery_rates", force: :cascade do |t|
    t.bigint "fulfillment_id"
    t.bigint "delivery_method_id"
    t.boolean "selected", default: false
    t.decimal "cost", precision: 19, scale: 4, default: "0.0"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "tax_rate_id"
    t.string "carrier"
    t.string "service_level"
    t.date "estimated_delivery_date"
    t.jsonb "metadata"
    t.string "name"
    t.boolean "unpriced", default: false, null: false
    t.index ["delivery_method_id"], name: "index_spree_delivery_rates_on_delivery_method_id"
    t.index ["fulfillment_id", "delivery_method_id"], name: "spree_delivery_rates_join_index"
    t.index ["fulfillment_id"], name: "index_spree_delivery_rates_on_fulfillment_id"
    t.index ["selected"], name: "index_spree_delivery_rates_on_selected"
    t.index ["tax_rate_id"], name: "index_spree_delivery_rates_on_tax_rate_id"
  end

  create_table "spree_delivery_zone_members", force: :cascade do |t|
    t.bigint "delivery_zone_id", null: false
    t.string "member_type", null: false
    t.bigint "country_id"
    t.bigint "state_id"
    t.string "postal_code_prefix"
    t.string "postal_code_from"
    t.string "postal_code_to"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "country_code"
    t.string "state_code"
    t.index ["country_code"], name: "index_spree_delivery_zone_members_on_country_code"
    t.index ["country_id"], name: "index_spree_delivery_zone_members_on_country_id"
    t.index ["delivery_zone_id"], name: "index_spree_delivery_zone_members_on_delivery_zone_id"
    t.index ["state_id"], name: "index_spree_delivery_zone_members_on_state_id"
  end

  create_table "spree_delivery_zones", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "description"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "delivery_profile_id"
    t.bigint "delivery_origin_group_id"
    t.index ["delivery_origin_group_id"], name: "index_spree_delivery_zones_on_delivery_origin_group_id"
    t.index ["delivery_profile_id"], name: "index_spree_delivery_zones_on_delivery_profile_id"
    t.index ["store_id", "name"], name: "index_spree_delivery_zones_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_delivery_zones_on_store_id"
  end

  create_table "spree_digital_assets", force: :cascade do |t|
    t.bigint "variant_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "authorized_clicks"
    t.integer "authorized_days"
    t.string "provider_type"
    t.jsonb "metadata"
    t.index ["variant_id"], name: "index_spree_digital_assets_on_variant_id"
  end

  create_table "spree_digital_links", force: :cascade do |t|
    t.bigint "digital_asset_id"
    t.bigint "line_item_id"
    t.string "token"
    t.integer "access_counter"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["digital_asset_id"], name: "index_spree_digital_links_on_digital_asset_id"
    t.index ["line_item_id"], name: "index_spree_digital_links_on_line_item_id"
    t.index ["token"], name: "index_spree_digital_links_on_token", unique: true
  end

  create_table "spree_discounts", force: :cascade do |t|
    t.bigint "cart_id"
    t.bigint "order_id"
    t.bigint "promotion_action_id"
    t.bigint "promotion_id"
    t.bigint "line_item_id"
    t.bigint "fulfillment_id"
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.string "label", null: false
    t.string "kind", null: false
    t.string "code"
    t.decimal "value", precision: 19, scale: 4
    t.string "value_type"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id"], name: "index_spree_discounts_on_cart_id"
    t.index ["code"], name: "index_spree_discounts_on_code"
    t.index ["fulfillment_id"], name: "index_spree_discounts_on_fulfillment_id"
    t.index ["line_item_id", "kind"], name: "index_spree_discounts_on_line_item_id_and_kind"
    t.index ["line_item_id"], name: "index_spree_discounts_on_line_item_id"
    t.index ["order_id"], name: "index_spree_discounts_on_order_id"
    t.index ["promotion_action_id"], name: "index_spree_discounts_on_promotion_action_id"
    t.index ["promotion_id"], name: "index_spree_discounts_on_promotion_id"
    t.check_constraint "amount <= 0::numeric", name: "chk_spree_discounts_amount_nonpositive"
  end

  create_table "spree_email_template_drafts", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "key", null: false
    t.string "locale", null: false
    t.text "subject"
    t.text "body", null: false
    t.text "base_subject"
    t.text "base_body", null: false
    t.integer "lock_version", default: 0, null: false
    t.string "updated_by_type"
    t.bigint "updated_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "key", "locale"], name: "index_spree_email_template_drafts_on_store_key_locale", unique: true
    t.index ["updated_by_type", "updated_by_id"], name: "index_spree_email_template_drafts_on_updated_by"
  end

  create_table "spree_email_template_revisions", force: :cascade do |t|
    t.bigint "email_template_id", null: false
    t.text "subject"
    t.text "body", null: false
    t.string "published_by_type"
    t.bigint "published_by_id"
    t.datetime "created_at", null: false
    t.index ["email_template_id", "created_at"], name: "index_spree_email_template_revisions_on_template_and_created"
    t.index ["published_by_type", "published_by_id"], name: "index_spree_email_template_revisions_on_published_by"
  end

  create_table "spree_email_templates", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "key", null: false
    t.string "locale", null: false
    t.string "status", null: false
    t.text "subject"
    t.text "body", null: false
    t.text "base_subject"
    t.text "base_body", null: false
    t.datetime "published_at", null: false
    t.string "published_by_type"
    t.bigint "published_by_id"
    t.datetime "reverted_at"
    t.string "reverted_by_type"
    t.bigint "reverted_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["published_by_type", "published_by_id"], name: "index_spree_email_templates_on_published_by"
    t.index ["reverted_by_type", "reverted_by_id"], name: "index_spree_email_templates_on_reverted_by"
    t.index ["status"], name: "index_spree_email_templates_on_status"
    t.index ["store_id", "key", "locale"], name: "index_spree_email_templates_on_store_key_locale", unique: true
  end

  create_table "spree_exchange_line_items", force: :cascade do |t|
    t.bigint "exchange_id", null: false
    t.bigint "fulfillment_item_id", null: false
    t.bigint "line_item_id", null: false
    t.bigint "original_variant_id", null: false
    t.bigint "new_variant_id", null: false
    t.integer "quantity", default: 1, null: false
    t.integer "received_quantity", default: 0, null: false
    t.boolean "resellable", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "original_included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "original_additional_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "new_included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "new_additional_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.integer "resellable_quantity", default: 0, null: false
    t.index ["exchange_id"], name: "index_spree_exchange_line_items_on_exchange_id"
    t.index ["fulfillment_item_id"], name: "index_spree_exchange_line_items_on_fulfillment_item_id"
    t.index ["line_item_id"], name: "index_spree_exchange_line_items_on_line_item_id"
    t.index ["new_variant_id"], name: "index_spree_exchange_line_items_on_new_variant_id"
    t.index ["original_variant_id"], name: "index_spree_exchange_line_items_on_original_variant_id"
  end

  create_table "spree_exchanges", force: :cascade do |t|
    t.string "number", null: false
    t.bigint "store_id", null: false
    t.bigint "order_id", null: false
    t.bigint "stock_location_id", null: false
    t.bigint "reason_id"
    t.bigint "created_by_id"
    t.string "status", null: false
    t.text "memo"
    t.datetime "approved_at"
    t.datetime "received_at"
    t.datetime "fulfilled_at"
    t.datetime "canceled_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "created_by_type"
    t.index ["created_by_id"], name: "index_spree_exchanges_on_created_by_id"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_exchanges_on_created_by_actor"
    t.index ["number"], name: "index_spree_exchanges_on_number", unique: true
    t.index ["order_id"], name: "index_spree_exchanges_on_order_id"
    t.index ["reason_id"], name: "index_spree_exchanges_on_reason_id"
    t.index ["status"], name: "index_spree_exchanges_on_status"
    t.index ["stock_location_id"], name: "index_spree_exchanges_on_stock_location_id"
    t.index ["store_id"], name: "index_spree_exchanges_on_store_id"
  end

  create_table "spree_exports", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "store_id", null: false
    t.string "number", limit: 32, null: false
    t.string "type", null: false
    t.jsonb "search_params"
    t.integer "format", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "seller_id"
    t.jsonb "preferences"
    t.index ["format"], name: "index_spree_exports_on_format"
    t.index ["number"], name: "index_spree_exports_on_number", unique: true
    t.index ["seller_id"], name: "index_spree_exports_on_seller_id"
    t.index ["store_id", "seller_id"], name: "index_spree_exports_on_store_id_and_seller_id"
    t.index ["store_id"], name: "index_spree_exports_on_store_id"
    t.index ["user_id"], name: "index_spree_exports_on_user_id"
  end

  create_table "spree_external_references", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "system", null: false
    t.string "resource_type", null: false
    t.bigint "resource_id", null: false
    t.string "external_id", null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["resource_type", "resource_id"], name: "idx_external_references_on_resource_lookup"
    t.index ["store_id", "system", "resource_type", "external_id"], name: "idx_external_references_on_external_id", unique: true
    t.index ["store_id", "system", "resource_type", "resource_id"], name: "idx_external_references_on_resource", unique: true
  end

  create_table "spree_fees", force: :cascade do |t|
    t.bigint "cart_id"
    t.bigint "order_id"
    t.bigint "line_item_id"
    t.bigint "fulfillment_id"
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.string "label", null: false
    t.string "kind", null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cart_id"], name: "index_spree_fees_on_cart_id"
    t.index ["fulfillment_id"], name: "index_spree_fees_on_fulfillment_id"
    t.index ["line_item_id"], name: "index_spree_fees_on_line_item_id"
    t.index ["order_id", "kind"], name: "index_spree_fees_on_order_id_and_kind"
    t.check_constraint "amount >= 0::numeric", name: "chk_spree_fees_amount_nonnegative"
  end

  create_table "spree_fulfillment_items", force: :cascade do |t|
    t.string "status"
    t.bigint "variant_id"
    t.bigint "order_id"
    t.bigint "fulfillment_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "pending", default: true
    t.bigint "line_item_id"
    t.integer "quantity", default: 1
    t.bigint "original_return_item_id"
    t.boolean "replacement", default: false, null: false
    t.index ["fulfillment_id"], name: "index_spree_fulfillment_items_on_fulfillment_id"
    t.index ["line_item_id"], name: "index_spree_fulfillment_items_on_line_item_id"
    t.index ["order_id"], name: "index_spree_fulfillment_items_on_order_id"
    t.index ["original_return_item_id"], name: "index_spree_fulfillment_items_on_original_return_item_id"
    t.index ["variant_id"], name: "index_spree_fulfillment_items_on_variant_id"
  end

  create_table "spree_fulfillments", force: :cascade do |t|
    t.string "tracking"
    t.string "number"
    t.decimal "cost", precision: 19, scale: 4, default: "0.0"
    t.datetime "fulfilled_at", precision: nil
    t.bigint "order_id"
    t.bigint "address_id"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "stock_location_id"
    t.decimal "adjustment_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "discount_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "pre_tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "non_taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.jsonb "metadata"
    t.string "fulfillment_type"
    t.jsonb "pickup_point_data"
    t.bigint "cart_id"
    t.datetime "delivered_at"
    t.index ["address_id"], name: "index_spree_fulfillments_on_address_id"
    t.index ["cart_id"], name: "index_spree_fulfillments_on_cart_id"
    t.index ["number"], name: "index_spree_fulfillments_on_number", unique: true
    t.index ["order_id"], name: "index_spree_fulfillments_on_order_id"
    t.index ["status"], name: "index_spree_fulfillments_on_status"
    t.index ["stock_location_id"], name: "index_spree_fulfillments_on_stock_location_id"
    t.index ["tracking"], name: "index_spree_fulfillments_on_tracking"
  end

  create_table "spree_gateway_customers", force: :cascade do |t|
    t.string "profile_id", null: false
    t.bigint "payment_method_id", null: false
    t.bigint "customer_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id", "payment_method_id"], name: "idx_on_customer_id_payment_method_id_75005644af", unique: true
    t.index ["customer_id"], name: "index_spree_gateway_customers_on_customer_id"
    t.index ["payment_method_id"], name: "index_spree_gateway_customers_on_payment_method_id"
  end

  create_table "spree_gateways", force: :cascade do |t|
    t.string "type"
    t.string "name"
    t.text "description"
    t.boolean "active", default: true
    t.string "environment", default: "development"
    t.string "server", default: "test"
    t.boolean "test_mode", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "preferences"
    t.index ["active"], name: "index_spree_gateways_on_active"
    t.index ["test_mode"], name: "index_spree_gateways_on_test_mode"
  end

  create_table "spree_gift_card_batches", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "created_by_id"
    t.integer "codes_count", default: 1, null: false
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.string "currency", null: false
    t.string "prefix"
    t.date "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_spree_gift_card_batches_on_created_by_id"
    t.index ["store_id"], name: "index_spree_gift_card_batches_on_store_id"
  end

  create_table "spree_gift_card_recipients", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "line_item_id", null: false
    t.string "email", null: false
    t.string "name"
    t.text "message"
    t.datetime "send_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["line_item_id"], name: "index_spree_gift_card_recipients_on_line_item_id", unique: true
    t.index ["store_id", "email"], name: "index_spree_gift_card_recipients_on_store_id_and_email"
  end

  create_table "spree_gift_cards", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "customer_id"
    t.bigint "gift_card_batch_id"
    t.bigint "created_by_id"
    t.string "code", null: false
    t.string "status", null: false
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.decimal "amount_authorized", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "amount_used", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency", null: false
    t.date "expires_at"
    t.datetime "redeemed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "line_item_id"
    t.index ["code"], name: "index_spree_gift_cards_on_code", unique: true
    t.index ["created_by_id"], name: "index_spree_gift_cards_on_created_by_id"
    t.index ["customer_id"], name: "index_spree_gift_cards_on_customer_id"
    t.index ["expires_at"], name: "index_spree_gift_cards_on_expires_at"
    t.index ["gift_card_batch_id"], name: "index_spree_gift_cards_on_gift_card_batch_id"
    t.index ["line_item_id"], name: "index_spree_gift_cards_on_line_item_id"
    t.index ["redeemed_at"], name: "index_spree_gift_cards_on_redeemed_at"
    t.index ["status"], name: "index_spree_gift_cards_on_status"
    t.index ["store_id"], name: "index_spree_gift_cards_on_store_id"
  end

  create_table "spree_import_mappings", force: :cascade do |t|
    t.bigint "import_id", null: false
    t.string "schema_field", null: false
    t.string "file_column"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["file_column"], name: "index_spree_import_mappings_on_file_column"
    t.index ["import_id", "schema_field"], name: "index_spree_import_mappings_on_import_id_and_schema_field", unique: true
    t.index ["import_id"], name: "index_spree_import_mappings_on_import_id"
  end

  create_table "spree_import_rows", force: :cascade do |t|
    t.bigint "import_id", null: false
    t.string "item_type"
    t.bigint "item_id"
    t.string "status", null: false
    t.integer "row_number", null: false
    t.text "data", null: false
    t.text "validation_errors"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["import_id", "row_number"], name: "index_spree_import_rows_on_import_id_and_row_number", unique: true
    t.index ["import_id", "status"], name: "index_spree_import_rows_on_import_id_and_status"
    t.index ["import_id"], name: "index_spree_import_rows_on_import_id"
    t.index ["item_type", "item_id"], name: "index_spree_import_rows_on_item"
    t.index ["status"], name: "index_spree_import_rows_on_status"
  end

  create_table "spree_imports", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "owner_type"
    t.bigint "owner_id"
    t.string "status", null: false
    t.string "number", limit: 32, null: false
    t.string "type", null: false
    t.text "processing_errors"
    t.integer "rows_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "processing_groups_count", default: 0
    t.integer "completed_groups_count", default: 0
    t.bigint "store_id"
    t.bigint "seller_id"
    t.jsonb "preferences"
    t.index ["number"], name: "index_spree_imports_on_number", unique: true
    t.index ["owner_type", "owner_id"], name: "index_spree_imports_on_owner"
    t.index ["seller_id"], name: "index_spree_imports_on_seller_id"
    t.index ["status"], name: "index_spree_imports_on_status"
    t.index ["store_id", "seller_id"], name: "index_spree_imports_on_store_id_and_seller_id"
    t.index ["store_id"], name: "index_spree_imports_on_store_id"
    t.index ["type"], name: "index_spree_imports_on_type"
    t.index ["user_id"], name: "index_spree_imports_on_user_id"
  end

  create_table "spree_integration_logs", force: :cascade do |t|
    t.bigint "integration_id", null: false
    t.string "operation", null: false
    t.integer "status"
    t.string "error"
    t.integer "duration_ms", default: 0, null: false
    t.jsonb "request"
    t.jsonb "response"
    t.datetime "created_at", null: false
    t.index ["created_at"], name: "index_spree_integration_logs_on_created_at"
    t.index ["integration_id", "created_at"], name: "index_spree_integration_logs_on_integration_id_and_created_at"
  end

  create_table "spree_integrations", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "type", null: false
    t.boolean "active", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "secret_preferences"
    t.jsonb "preferences"
    t.index ["active"], name: "index_spree_integrations_on_active"
    t.index ["store_id", "type"], name: "index_spree_integrations_on_store_id_and_type", unique: true
    t.index ["store_id"], name: "index_spree_integrations_on_store_id"
    t.index ["type"], name: "index_spree_integrations_on_type"
  end

  create_table "spree_invitations", force: :cascade do |t|
    t.string "email", null: false
    t.string "token", null: false
    t.string "status", null: false
    t.string "resource_type", null: false
    t.bigint "resource_id", null: false
    t.string "inviter_type", null: false
    t.bigint "inviter_id", null: false
    t.string "invitee_type"
    t.bigint "invitee_id"
    t.bigint "role_id", null: false
    t.datetime "accepted_at"
    t.datetime "expires_at"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_spree_invitations_on_deleted_at"
    t.index ["email"], name: "index_spree_invitations_on_email"
    t.index ["expires_at"], name: "index_spree_invitations_on_expires_at"
    t.index ["invitee_type", "invitee_id"], name: "index_spree_invitations_on_invitee"
    t.index ["inviter_type", "inviter_id"], name: "index_spree_invitations_on_inviter"
    t.index ["resource_type", "resource_id"], name: "index_spree_invitations_on_resource"
    t.index ["role_id"], name: "index_spree_invitations_on_role_id"
    t.index ["status"], name: "index_spree_invitations_on_status"
    t.index ["token"], name: "index_spree_invitations_on_token", unique: true
  end

  create_table "spree_invoice_requests", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "order_id", null: false
    t.bigint "customer_id"
    t.bigint "billing_address_id"
    t.bigint "invoice_id"
    t.string "status", null: false
    t.string "company_name"
    t.string "tax_id"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["billing_address_id"], name: "index_spree_invoice_requests_on_billing_address_id"
    t.index ["customer_id"], name: "index_spree_invoice_requests_on_customer_id"
    t.index ["invoice_id"], name: "index_spree_invoice_requests_on_invoice_id"
    t.index ["order_id"], name: "idx_spree_invoice_requests_on_open_order", unique: true, where: "((status)::text = 'open'::text)"
    t.index ["order_id"], name: "index_spree_invoice_requests_on_order_id"
    t.index ["store_id"], name: "index_spree_invoice_requests_on_store_id"
  end

  create_table "spree_invoice_sequences", force: :cascade do |t|
    t.bigint "business_entity_id", null: false
    t.string "kind", null: false
    t.string "period", null: false
    t.bigint "value", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["business_entity_id", "kind", "period"], name: "idx_spree_invoice_sequences_on_entity_kind_period", unique: true
  end

  create_table "spree_invoices", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "issuer_type", null: false
    t.bigint "issuer_id", null: false
    t.bigint "order_id"
    t.bigint "seller_payout_id"
    t.bigint "original_invoice_id"
    t.string "uploaded_by_type"
    t.bigint "uploaded_by_id"
    t.string "kind", null: false
    t.string "source", null: false
    t.string "number", null: false
    t.date "issued_on", null: false
    t.date "supplied_on"
    t.string "currency", null: false
    t.decimal "net_total", precision: 19, scale: 4
    t.decimal "tax_total", precision: 19, scale: 4
    t.decimal "total", precision: 19, scale: 4, null: false
    t.datetime "sent_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "tax_summary"
    t.jsonb "issuer_tax_identifiers"
    t.index ["issuer_type", "issuer_id", "kind", "number"], name: "idx_spree_invoices_on_issuer_kind_and_number", unique: true
    t.index ["order_id", "kind"], name: "index_spree_invoices_on_order_id_and_kind"
    t.index ["original_invoice_id"], name: "index_spree_invoices_on_original_invoice_id"
    t.index ["seller_payout_id"], name: "index_spree_invoices_on_seller_payout_id"
    t.index ["store_id", "issued_on"], name: "index_spree_invoices_on_store_id_and_issued_on"
  end

  create_table "spree_line_items", force: :cascade do |t|
    t.bigint "variant_id"
    t.bigint "order_id"
    t.integer "quantity", null: false
    t.decimal "price", precision: 19, scale: 4, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "currency"
    t.decimal "cost_price", precision: 19, scale: 4
    t.bigint "tax_category_id"
    t.decimal "adjustment_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "discount_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "pre_tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "non_taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.jsonb "metadata"
    t.bigint "price_list_id"
    t.bigint "cart_id"
    t.bigint "seller_id"
    t.string "price_source"
    t.index ["cart_id"], name: "index_spree_line_items_on_cart_id"
    t.index ["order_id"], name: "index_spree_line_items_on_order_id"
    t.index ["price_list_id"], name: "index_spree_line_items_on_price_list_id"
    t.index ["seller_id"], name: "index_spree_line_items_on_seller_id"
    t.index ["tax_category_id"], name: "index_spree_line_items_on_tax_category_id"
    t.index ["variant_id"], name: "index_spree_line_items_on_variant_id"
  end

  create_table "spree_log_entries", force: :cascade do |t|
    t.string "source_type"
    t.bigint "source_id"
    t.text "details"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["source_id", "source_type"], name: "index_spree_log_entries_on_source_id_and_source_type"
  end

  create_table "spree_maintenance_task_runs", force: :cascade do |t|
    t.string "task_name", null: false
    t.string "status", null: false
    t.boolean "dry_run", default: false, null: false
    t.string "cursor"
    t.integer "tick_count", default: 0, null: false
    t.integer "tick_total"
    t.decimal "time_running", precision: 12, scale: 3, default: "0.0", null: false
    t.datetime "started_at"
    t.datetime "ended_at"
    t.string "error_class"
    t.text "error_message"
    t.text "error_backtrace"
    t.string "job_id"
    t.string "initiated_via", null: false
    t.bigint "admin_user_id"
    t.bigint "api_key_id"
    t.jsonb "arguments"
    t.jsonb "tallies"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["admin_user_id"], name: "index_spree_maintenance_task_runs_on_admin_user_id"
    t.index ["api_key_id"], name: "index_spree_maintenance_task_runs_on_api_key_id"
    t.index ["created_at"], name: "index_spree_maintenance_task_runs_on_created_at"
    t.index ["task_name", "status"], name: "index_spree_maintenance_task_runs_on_task_name_and_status"
  end

  create_table "spree_market_countries", force: :cascade do |t|
    t.bigint "market_id", null: false
    t.bigint "country_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "country_code"
    t.index ["country_id"], name: "index_spree_market_countries_on_country_id"
    t.index ["market_id", "country_code"], name: "index_spree_market_countries_on_market_id_and_country_code", unique: true
    t.index ["market_id", "country_id"], name: "index_spree_market_countries_on_market_id_and_country_id", unique: true
    t.index ["market_id"], name: "index_spree_market_countries_on_market_id"
  end

  create_table "spree_markets", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "currency", null: false
    t.string "default_locale", null: false
    t.string "supported_locales"
    t.boolean "tax_inclusive", default: false, null: false
    t.boolean "default", default: false, null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.string "tax_provider"
    t.bigint "business_entity_id"
    t.index ["business_entity_id"], name: "index_spree_markets_on_business_entity_id"
    t.index ["deleted_at"], name: "index_spree_markets_on_deleted_at"
    t.index ["store_id", "default"], name: "index_spree_markets_on_store_id_and_default", where: "(deleted_at IS NULL)"
    t.index ["store_id", "name"], name: "index_spree_markets_on_store_id_and_name", unique: true, where: "(deleted_at IS NULL)"
    t.index ["store_id", "position"], name: "index_spree_markets_on_store_id_and_position"
    t.index ["store_id"], name: "index_spree_markets_on_store_id"
  end

  create_table "spree_media", force: :cascade do |t|
    t.string "viewable_type"
    t.bigint "viewable_id"
    t.integer "attachment_width"
    t.integer "attachment_height"
    t.integer "attachment_file_size"
    t.integer "position"
    t.string "attachment_content_type"
    t.string "attachment_file_name"
    t.string "type", limit: 75
    t.datetime "attachment_updated_at", precision: nil
    t.text "alt"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.jsonb "metadata"
    t.string "session_id"
    t.string "media_type"
    t.decimal "focal_point_x", precision: 5, scale: 4
    t.decimal "focal_point_y", precision: 5, scale: 4
    t.string "external_video_url"
    t.bigint "store_id"
    t.text "external_url"
    t.index ["media_type"], name: "index_spree_media_on_media_type"
    t.index ["position"], name: "index_spree_media_on_position"
    t.index ["store_id"], name: "index_spree_media_on_store_id"
    t.index ["viewable_id"], name: "index_assets_on_viewable_id"
    t.index ["viewable_type", "type"], name: "index_assets_on_viewable_type_and_type"
  end

  create_table "spree_newsletter_subscribers", force: :cascade do |t|
    t.string "email", null: false
    t.bigint "customer_id"
    t.datetime "verified_at"
    t.string "verification_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "metadata"
    t.bigint "store_id", null: false
    t.index ["customer_id"], name: "index_spree_newsletter_subscribers_on_customer_id"
    t.index ["email", "store_id"], name: "index_spree_newsletter_subscribers_on_email_and_store_id", unique: true
    t.index ["store_id"], name: "index_spree_newsletter_subscribers_on_store_id"
    t.index ["verification_token"], name: "index_spree_newsletter_subscribers_on_verification_token", unique: true
    t.index ["verified_at"], name: "index_spree_newsletter_subscribers_on_verified_at"
  end

  create_table "spree_number_sequences", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "resource_type", null: false
    t.bigint "value", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "resource_type"], name: "index_spree_number_sequences_on_store_and_resource", unique: true
    t.index ["store_id"], name: "index_spree_number_sequences_on_store_id"
  end

  create_table "spree_oauth_access_grants", force: :cascade do |t|
    t.string "resource_owner_type", null: false
    t.bigint "resource_owner_id", null: false
    t.bigint "application_id", null: false
    t.string "token", null: false
    t.integer "expires_in", null: false
    t.text "redirect_uri"
    t.string "scopes", default: "", null: false
    t.datetime "revoked_at"
    t.string "code_challenge"
    t.string "code_challenge_method"
    t.text "resource"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id"], name: "index_spree_oauth_access_grants_on_application_id"
    t.index ["resource_owner_type", "resource_owner_id"], name: "index_spree_oauth_access_grants_on_resource_owner"
    t.index ["token"], name: "index_spree_oauth_access_grants_on_token", unique: true
  end

  create_table "spree_oauth_access_tokens", force: :cascade do |t|
    t.string "resource_owner_type"
    t.bigint "resource_owner_id"
    t.bigint "application_id"
    t.text "token", null: false
    t.text "refresh_token"
    t.integer "expires_in"
    t.datetime "revoked_at"
    t.string "scopes"
    t.string "previous_refresh_token", default: "", null: false
    t.text "resource"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["application_id"], name: "index_spree_oauth_access_tokens_on_application_id"
    t.index ["refresh_token"], name: "index_spree_oauth_access_tokens_on_refresh_token", unique: true
    t.index ["resource_owner_type", "resource_owner_id"], name: "index_spree_oauth_access_tokens_on_resource_owner"
    t.index ["token"], name: "index_spree_oauth_access_tokens_on_token", unique: true
  end

  create_table "spree_oauth_applications", force: :cascade do |t|
    t.string "name", null: false
    t.string "uid", null: false
    t.string "secret"
    t.text "redirect_uri"
    t.string "scopes", default: "", null: false
    t.boolean "confidential", default: false, null: false
    t.bigint "store_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id"], name: "index_spree_oauth_applications_on_store_id"
    t.index ["uid"], name: "index_spree_oauth_applications_on_uid", unique: true
  end

  create_table "spree_option_type_product_types", force: :cascade do |t|
    t.bigint "product_type_id"
    t.bigint "option_type_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["option_type_id"], name: "index_option_type_product_types_on_option_type_id"
    t.index ["product_type_id", "option_type_id"], name: "index_option_type_product_types_uniqueness", unique: true
  end

  create_table "spree_option_type_translations", force: :cascade do |t|
    t.string "label"
    t.string "locale", null: false
    t.bigint "spree_option_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_spree_option_type_translations_on_locale"
    t.index ["spree_option_type_id", "locale"], name: "unique_option_type_id_per_locale", unique: true
  end

  create_table "spree_option_types", force: :cascade do |t|
    t.string "name", limit: 100
    t.string "label", limit: 100
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "filterable", default: true, null: false
    t.jsonb "metadata"
    t.string "kind", default: "dropdown", null: false
    t.bigint "store_id"
    t.index ["filterable"], name: "index_spree_option_types_on_filterable"
    t.index ["kind"], name: "index_spree_option_types_on_kind"
    t.index ["position"], name: "index_spree_option_types_on_position"
    t.index ["store_id", "name"], name: "index_spree_option_types_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_option_types_on_store_id"
  end

  create_table "spree_option_value_translations", force: :cascade do |t|
    t.string "label"
    t.string "locale", null: false
    t.bigint "spree_option_value_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_spree_option_value_translations_on_locale"
    t.index ["spree_option_value_id", "locale"], name: "unique_option_value_id_per_locale", unique: true
  end

  create_table "spree_option_value_variants", force: :cascade do |t|
    t.bigint "variant_id"
    t.bigint "option_value_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["option_value_id"], name: "index_spree_option_value_variants_on_option_value_id"
    t.index ["variant_id", "option_value_id"], name: "index_option_values_variants_on_variant_id_and_option_value_id", unique: true
    t.index ["variant_id"], name: "index_spree_option_value_variants_on_variant_id"
  end

  create_table "spree_option_values", force: :cascade do |t|
    t.integer "position"
    t.string "name"
    t.string "label"
    t.bigint "option_type_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "metadata"
    t.string "color_code"
    t.index ["name"], name: "index_spree_option_values_on_name"
    t.index ["option_type_id", "name"], name: "index_spree_option_values_on_option_type_id_and_name", unique: true
    t.index ["option_type_id"], name: "index_spree_option_values_on_option_type_id"
    t.index ["position"], name: "index_spree_option_values_on_position"
  end

  create_table "spree_order_cancellation_reasons", force: :cascade do |t|
    t.string "name", null: false
    t.bigint "store_id", null: false
    t.boolean "active", default: true, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "name"], name: "idx_order_cancellation_reasons_on_store_and_name", unique: true
    t.index ["store_id"], name: "index_spree_order_cancellation_reasons_on_store_id"
  end

  create_table "spree_order_change_actions", force: :cascade do |t|
    t.bigint "order_change_id", null: false
    t.string "kind", null: false
    t.bigint "line_item_id"
    t.bigint "variant_id"
    t.bigint "fulfillment_id"
    t.bigint "delivery_method_id"
    t.bigint "discount_id"
    t.integer "quantity"
    t.string "label"
    t.decimal "value", precision: 19, scale: 4
    t.string "value_type"
    t.decimal "amount", precision: 19, scale: 4
    t.integer "position", default: 0, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["delivery_method_id"], name: "index_spree_order_change_actions_on_delivery_method_id"
    t.index ["discount_id"], name: "index_spree_order_change_actions_on_discount_id"
    t.index ["fulfillment_id"], name: "index_spree_order_change_actions_on_fulfillment_id"
    t.index ["line_item_id"], name: "index_spree_order_change_actions_on_line_item_id"
    t.index ["order_change_id"], name: "index_spree_order_change_actions_on_order_change_id"
    t.index ["variant_id"], name: "index_spree_order_change_actions_on_variant_id"
  end

  create_table "spree_order_changes", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.string "requested_by_type"
    t.bigint "requested_by_id"
    t.string "confirmed_by_type"
    t.bigint "confirmed_by_id"
    t.string "canceled_by_type"
    t.bigint "canceled_by_id"
    t.bigint "return_id"
    t.bigint "exchange_id"
    t.bigint "claim_id"
    t.string "status", null: false
    t.datetime "requested_at"
    t.datetime "confirmed_at"
    t.datetime "canceled_at"
    t.decimal "previous_total", precision: 10, scale: 2
    t.decimal "new_total", precision: 10, scale: 2
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["canceled_by_type", "canceled_by_id"], name: "index_spree_order_changes_on_canceled_by"
    t.index ["claim_id"], name: "index_spree_order_changes_on_claim_id"
    t.index ["confirmed_by_type", "confirmed_by_id"], name: "index_spree_order_changes_on_confirmed_by"
    t.index ["exchange_id"], name: "index_spree_order_changes_on_exchange_id"
    t.index ["order_id"], name: "index_spree_order_changes_on_order_id"
    t.index ["order_id"], name: "index_spree_order_changes_one_open_per_order", unique: true, where: "((status)::text = ANY ((ARRAY['pending'::character varying, 'requested'::character varying])::text[]))"
    t.index ["requested_by_type", "requested_by_id"], name: "index_spree_order_changes_on_requested_by"
    t.index ["return_id"], name: "index_spree_order_changes_on_return_id"
    t.index ["status"], name: "index_spree_order_changes_on_status"
  end

  create_table "spree_order_documents", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "order_id", null: false
    t.string "uploaded_by_type"
    t.bigint "uploaded_by_id"
    t.string "label", null: false
    t.boolean "customer_visible", default: false, null: false
    t.boolean "uploaded_by_customer", default: false, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_spree_order_documents_on_order_id"
    t.index ["store_id"], name: "index_spree_order_documents_on_store_id"
  end

  create_table "spree_order_groups", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "customer_id"
    t.bigint "cart_id"
    t.string "number", null: false
    t.string "currency", null: false
    t.string "email"
    t.string "token"
    t.bigint "ship_address_id"
    t.bigint "bill_address_id"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "confirmation_delivered", default: false
    t.boolean "store_owner_notification_delivered", default: false
    t.index ["bill_address_id"], name: "index_spree_order_groups_on_bill_address_id"
    t.index ["cart_id"], name: "index_spree_order_groups_on_cart_id", unique: true
    t.index ["confirmation_delivered"], name: "index_spree_order_groups_on_confirmation_delivered"
    t.index ["customer_id"], name: "index_spree_order_groups_on_customer_id"
    t.index ["number"], name: "index_spree_order_groups_on_number", unique: true
    t.index ["ship_address_id"], name: "index_spree_order_groups_on_ship_address_id"
    t.index ["store_id", "created_at"], name: "index_spree_order_groups_on_store_id_and_created_at"
    t.index ["store_id"], name: "index_spree_order_groups_on_store_id"
    t.index ["token"], name: "index_spree_order_groups_on_token"
  end

  create_table "spree_order_promotions", force: :cascade do |t|
    t.bigint "order_id"
    t.bigint "promotion_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.bigint "cart_id"
    t.index ["cart_id"], name: "index_spree_order_promotions_on_cart_id"
    t.index ["order_id"], name: "index_spree_order_promotions_on_order_id"
    t.index ["promotion_id", "order_id"], name: "index_spree_order_promotions_on_promotion_id_and_order_id", unique: true
    t.index ["promotion_id"], name: "index_spree_order_promotions_on_promotion_id"
  end

  create_table "spree_order_routing_rules", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "channel_id", null: false
    t.string "type", null: false
    t.integer "position", null: false
    t.boolean "active", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "preferences"
    t.index ["channel_id", "active", "position"], name: "idx_order_routing_rules_lookup"
    t.index ["channel_id", "position"], name: "index_spree_order_routing_rules_on_channel_id_and_position"
    t.index ["channel_id", "type"], name: "idx_order_routing_rules_channel_type", unique: true
    t.index ["channel_id"], name: "index_spree_order_routing_rules_on_channel_id"
    t.index ["store_id"], name: "index_spree_order_routing_rules_on_store_id"
    t.index ["type"], name: "index_spree_order_routing_rules_on_type"
  end

  create_table "spree_orders", force: :cascade do |t|
    t.string "number", limit: 32
    t.decimal "item_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "customer_id"
    t.datetime "completed_at", precision: nil
    t.bigint "bill_address_id"
    t.bigint "ship_address_id"
    t.decimal "payment_total", precision: 19, scale: 4, default: "0.0"
    t.string "fulfillment_status"
    t.string "payment_status"
    t.string "email"
    t.text "customer_note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "currency"
    t.string "last_ip_address"
    t.bigint "created_by_id"
    t.decimal "delivery_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0"
    t.decimal "discount_total", precision: 19, scale: 4, default: "0.0"
    t.string "channel", default: "spree"
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.integer "total_quantity", default: 0
    t.bigint "approver_id"
    t.datetime "approved_at", precision: nil
    t.boolean "confirmation_delivered", default: false
    t.boolean "considered_risky", default: false
    t.string "token"
    t.datetime "canceled_at", precision: nil
    t.bigint "canceler_id"
    t.bigint "store_id"
    t.integer "lock_version", default: 0, null: false
    t.decimal "taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "non_taxable_adjustment_total", precision: 19, scale: 4, default: "0.0", null: false
    t.boolean "store_owner_notification_delivered"
    t.jsonb "metadata"
    t.text "internal_note"
    t.boolean "accept_marketing", default: false
    t.boolean "signup_for_an_account", default: false
    t.bigint "gift_card_id"
    t.string "locale"
    t.bigint "market_id"
    t.string "status", default: "draft", null: false
    t.bigint "preferred_stock_location_id"
    t.bigint "channel_id"
    t.bigint "cart_id"
    t.decimal "fee_total", precision: 19, scale: 4, default: "0.0"
    t.string "coupon_code"
    t.bigint "company_id"
    t.bigint "seller_id"
    t.bigint "order_group_id"
    t.string "po_number"
    t.bigint "cancel_reason_id"
    t.text "cancel_note"
    t.decimal "commission_amount_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "commission_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "commission_total", precision: 19, scale: 4, default: "0.0", null: false
    t.string "created_by_type"
    t.string "approver_type"
    t.string "canceler_type"
    t.jsonb "applied_tax_exemptions"
    t.index ["approver_id"], name: "index_spree_orders_on_approver_id"
    t.index ["approver_type", "approver_id"], name: "index_spree_orders_on_approver_actor"
    t.index ["bill_address_id"], name: "index_spree_orders_on_bill_address_id"
    t.index ["cancel_reason_id"], name: "index_spree_orders_on_cancel_reason_id"
    t.index ["canceler_id"], name: "index_spree_orders_on_canceler_id"
    t.index ["canceler_type", "canceler_id"], name: "index_spree_orders_on_canceler_actor"
    t.index ["cart_id"], name: "index_spree_orders_on_cart_id", unique: true
    t.index ["channel_id"], name: "index_spree_orders_on_channel_id"
    t.index ["company_id"], name: "index_spree_orders_on_company_id"
    t.index ["completed_at"], name: "index_spree_orders_on_completed_at"
    t.index ["confirmation_delivered"], name: "index_spree_orders_on_confirmation_delivered"
    t.index ["considered_risky"], name: "index_spree_orders_on_considered_risky"
    t.index ["coupon_code"], name: "index_spree_orders_on_coupon_code"
    t.index ["created_by_id"], name: "index_spree_orders_on_created_by_id"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_orders_on_created_by_actor"
    t.index ["customer_id", "created_by_id"], name: "index_spree_orders_on_customer_id_and_created_by_id"
    t.index ["fulfillment_status"], name: "index_spree_orders_on_fulfillment_status"
    t.index ["gift_card_id"], name: "index_spree_orders_on_gift_card_id"
    t.index ["market_id"], name: "index_spree_orders_on_market_id"
    t.index ["number"], name: "index_spree_orders_on_number", unique: true
    t.index ["order_group_id"], name: "index_spree_orders_on_order_group_id"
    t.index ["payment_status"], name: "index_spree_orders_on_payment_status"
    t.index ["po_number"], name: "index_spree_orders_on_po_number"
    t.index ["preferred_stock_location_id"], name: "index_spree_orders_on_preferred_stock_location_id"
    t.index ["seller_id"], name: "index_spree_orders_on_seller_id"
    t.index ["ship_address_id"], name: "index_spree_orders_on_ship_address_id"
    t.index ["status"], name: "index_spree_orders_on_status"
    t.index ["store_id", "email"], name: "index_spree_orders_on_store_id_and_email"
    t.index ["store_id"], name: "index_spree_orders_on_store_id"
    t.index ["token"], name: "index_spree_orders_on_token"
  end

  create_table "spree_package_types", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "kind", null: false
    t.decimal "length", precision: 8, scale: 2
    t.decimal "width", precision: 8, scale: 2
    t.decimal "height", precision: 8, scale: 2
    t.string "dimensions_unit"
    t.decimal "weight", precision: 10, scale: 2
    t.decimal "max_weight", precision: 10, scale: 2
    t.string "weight_unit"
    t.boolean "default", default: false, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "seller_id"
    t.index ["seller_id"], name: "index_spree_package_types_on_seller_id"
    t.index ["store_id", "name"], name: "index_spree_package_types_marketplace_name", unique: true, where: "(seller_id IS NULL)"
    t.index ["store_id", "seller_id", "name"], name: "index_spree_package_types_seller_name", unique: true, where: "(seller_id IS NOT NULL)"
    t.index ["store_id", "seller_id"], name: "index_spree_package_types_seller_default", unique: true, where: "((\"default\" = true) AND (seller_id IS NOT NULL))"
    t.index ["store_id"], name: "index_spree_package_types_marketplace_default", unique: true, where: "((\"default\" = true) AND (seller_id IS NULL))"
    t.index ["store_id"], name: "index_spree_package_types_on_store_id"
  end

  create_table "spree_payment_capture_events", force: :cascade do |t|
    t.decimal "amount", precision: 19, scale: 4, default: "0.0"
    t.bigint "payment_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "status"
    t.string "transaction_id"
    t.index ["payment_id"], name: "index_spree_payment_capture_events_on_payment_id"
    t.index ["transaction_id"], name: "index_spree_payment_capture_events_on_transaction_id"
  end

  create_table "spree_payment_method_rules", force: :cascade do |t|
    t.string "type", null: false
    t.bigint "payment_method_id", null: false
    t.jsonb "preferences"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["payment_method_id", "type"], name: "idx_payment_method_rules_uniqueness", unique: true
    t.index ["payment_method_id"], name: "index_spree_payment_method_rules_on_payment_method_id"
  end

  create_table "spree_payment_methods", force: :cascade do |t|
    t.string "type"
    t.string "name"
    t.text "description"
    t.boolean "active", default: true
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "auto_capture"
    t.integer "position", default: 0
    t.jsonb "metadata"
    t.jsonb "settings"
    t.bigint "store_id"
    t.string "capture_method"
    t.boolean "storefront_visible", default: true, null: false
    t.text "secret_preferences"
    t.jsonb "preferences"
    t.index ["id", "type"], name: "index_spree_payment_methods_on_id_and_type"
    t.index ["store_id"], name: "index_spree_payment_methods_on_store_id"
  end

  create_table "spree_payment_methods_stores", id: false, force: :cascade do |t|
    t.bigint "payment_method_id"
    t.bigint "store_id"
    t.index ["payment_method_id", "store_id"], name: "payment_mentod_id_store_id_unique_index", unique: true
    t.index ["payment_method_id"], name: "index_spree_payment_methods_stores_on_payment_method_id"
    t.index ["store_id"], name: "index_spree_payment_methods_stores_on_store_id"
  end

  create_table "spree_payment_sessions", force: :cascade do |t|
    t.string "type", null: false
    t.bigint "order_id"
    t.bigint "payment_method_id", null: false
    t.bigint "customer_id"
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.string "currency", null: false
    t.string "status", null: false
    t.string "external_id", null: false
    t.jsonb "external_data"
    t.datetime "expires_at"
    t.string "customer_external_id"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "cart_id"
    t.index ["cart_id"], name: "index_spree_payment_sessions_on_cart_id"
    t.index ["customer_id"], name: "index_spree_payment_sessions_on_customer_id"
    t.index ["deleted_at"], name: "index_spree_payment_sessions_on_deleted_at"
    t.index ["expires_at"], name: "index_spree_payment_sessions_on_expires_at"
    t.index ["external_id"], name: "index_spree_payment_sessions_on_external_id"
    t.index ["order_id", "payment_method_id", "external_id"], name: "idx_payment_sessions_order_method_external", unique: true
    t.index ["order_id"], name: "index_spree_payment_sessions_on_order_id"
    t.index ["payment_method_id"], name: "index_spree_payment_sessions_on_payment_method_id"
    t.index ["status"], name: "index_spree_payment_sessions_on_status"
    t.index ["type"], name: "index_spree_payment_sessions_on_type"
  end

  create_table "spree_payment_setup_sessions", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "payment_method_id", null: false
    t.string "payment_source_type"
    t.bigint "payment_source_id"
    t.string "status", null: false
    t.string "external_id"
    t.string "external_client_secret"
    t.jsonb "external_data"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "type"
    t.index ["customer_id"], name: "index_spree_payment_setup_sessions_on_customer_id"
    t.index ["deleted_at"], name: "index_spree_payment_setup_sessions_on_deleted_at"
    t.index ["external_id", "payment_method_id"], name: "idx_spree_pss_unique_external_id_per_pm", unique: true
    t.index ["payment_method_id"], name: "index_spree_payment_setup_sessions_on_payment_method_id"
    t.index ["payment_source_type", "payment_source_id"], name: "idx_spree_pss_on_payment_source"
    t.index ["status"], name: "index_spree_payment_setup_sessions_on_status"
    t.index ["type"], name: "index_spree_payment_setup_sessions_on_type"
  end

  create_table "spree_payment_sources", force: :cascade do |t|
    t.string "gateway_payment_profile_id"
    t.string "type"
    t.bigint "payment_method_id"
    t.bigint "customer_id"
    t.jsonb "metadata"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "gateway_customer_profile_id"
    t.index ["customer_id"], name: "index_spree_payment_sources_on_customer_id"
    t.index ["payment_method_id"], name: "index_spree_payment_sources_on_payment_method_id"
    t.index ["type", "gateway_payment_profile_id", "payment_method_id"], name: "index_payment_sources_on_type_profile_id_and_payment_method", unique: true
    t.index ["type"], name: "index_spree_payment_sources_on_type"
  end

  create_table "spree_payment_splits", force: :cascade do |t|
    t.bigint "payment_id", null: false
    t.bigint "order_id", null: false
    t.decimal "authorized_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "captured_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "refunded_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "claimed_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.index ["order_id"], name: "index_spree_payment_splits_on_order_id"
    t.index ["payment_id", "order_id"], name: "index_spree_payment_splits_on_payment_id_and_order_id", unique: true
  end

  create_table "spree_payments", force: :cascade do |t|
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "order_id"
    t.string "source_type"
    t.bigint "source_id"
    t.bigint "payment_method_id"
    t.string "status"
    t.string "response_code"
    t.string "avs_response"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "number"
    t.string "cvv_response_code"
    t.string "cvv_response_message"
    t.jsonb "metadata"
    t.bigint "cart_id"
    t.bigint "order_group_id"
    t.string "initiator"
    t.string "failure_kind"
    t.index ["cart_id"], name: "index_spree_payments_on_cart_id"
    t.index ["created_at"], name: "index_spree_payments_on_created_at"
    t.index ["number"], name: "index_spree_payments_on_number", unique: true
    t.index ["order_group_id"], name: "index_spree_payments_on_order_group_id"
    t.index ["order_id", "payment_method_id", "response_code"], name: "idx_payments_order_method_response_code", unique: true, where: "(response_code IS NOT NULL)"
    t.index ["order_id"], name: "index_spree_payments_on_order_id"
    t.index ["payment_method_id"], name: "index_spree_payments_on_payment_method_id"
    t.index ["source_id", "source_type"], name: "index_spree_payments_on_source_id_and_source_type"
  end

  create_table "spree_policies", force: :cascade do |t|
    t.string "slug", null: false
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "owner_type"
    t.bigint "owner_id"
    t.text "body"
    t.index ["owner_id", "owner_type", "slug"], name: "index_spree_policies_on_owner_id_and_owner_type_and_slug", unique: true
    t.index ["owner_type", "owner_id"], name: "index_spree_policies_on_owner"
  end

  create_table "spree_policy_translations", force: :cascade do |t|
    t.string "locale", null: false
    t.string "name"
    t.bigint "spree_policy_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "body"
    t.index ["spree_policy_id", "locale"], name: "index_spree_policy_translations_on_spree_policy_id_and_locale", unique: true
    t.index ["spree_policy_id"], name: "index_spree_policy_translations_on_spree_policy_id"
  end

  create_table "spree_price_adjustment_tiers", force: :cascade do |t|
    t.bigint "price_list_id", null: false
    t.integer "min_quantity", default: 1, null: false
    t.decimal "percentage", precision: 6, scale: 3, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["price_list_id", "min_quantity"], name: "index_spree_price_adjustment_tiers_on_list_and_quantity", unique: true
  end

  create_table "spree_price_histories", force: :cascade do |t|
    t.bigint "price_id", null: false
    t.bigint "variant_id", null: false
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.decimal "compare_at_amount", precision: 19, scale: 4
    t.string "currency", null: false
    t.datetime "recorded_at", null: false
    t.datetime "created_at", null: false
    t.index ["price_id", "recorded_at"], name: "idx_price_histories_price_recorded"
    t.index ["recorded_at"], name: "idx_price_histories_recorded_at"
    t.index ["variant_id", "currency", "recorded_at"], name: "idx_price_histories_variant_currency_recorded"
  end

  create_table "spree_price_lists", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.text "description"
    t.integer "position", default: 0, null: false
    t.string "status", default: "draft", null: false
    t.datetime "starts_at"
    t.datetime "ends_at"
    t.string "match_policy", default: "all", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.bigint "catalog_id"
    t.decimal "price_adjustment_percentage", precision: 6, scale: 3
    t.boolean "adjust_compare_at", default: false, null: false
    t.index ["catalog_id"], name: "index_spree_price_lists_one_per_catalog", unique: true, where: "((catalog_id IS NOT NULL) AND (deleted_at IS NULL))"
    t.index ["deleted_at"], name: "index_spree_price_lists_on_deleted_at"
    t.index ["position"], name: "index_spree_price_lists_on_position"
    t.index ["starts_at", "ends_at"], name: "index_spree_price_lists_on_starts_at_and_ends_at"
    t.index ["status"], name: "index_spree_price_lists_on_status"
    t.index ["store_id", "status", "position"], name: "index_spree_price_lists_on_store_id_and_status_and_position"
    t.index ["store_id"], name: "index_spree_price_lists_on_store_id"
  end

  create_table "spree_price_rules", force: :cascade do |t|
    t.bigint "price_list_id", null: false
    t.string "type", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "preferences"
    t.index ["price_list_id", "type"], name: "index_spree_price_rules_on_price_list_id_and_type", unique: true
    t.index ["price_list_id"], name: "index_spree_price_rules_on_price_list_id"
    t.index ["type"], name: "index_spree_price_rules_on_type"
  end

  create_table "spree_prices", force: :cascade do |t|
    t.bigint "variant_id", null: false
    t.decimal "amount", precision: 19, scale: 4
    t.string "currency"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.decimal "compare_at_amount", precision: 19, scale: 4
    t.bigint "price_list_id"
    t.integer "min_quantity", default: 1, null: false
    t.index ["deleted_at"], name: "index_spree_prices_on_deleted_at"
    t.index ["price_list_id"], name: "index_spree_prices_on_price_list_id"
    t.index ["variant_id", "currency", "price_list_id", "min_quantity"], name: "index_spree_prices_on_variant_currency_list_quantity", unique: true, where: "((price_list_id IS NOT NULL) AND (deleted_at IS NULL) AND (amount IS NOT NULL))"
    t.index ["variant_id", "currency"], name: "index_spree_prices_on_variant_id_and_currency", unique: true, where: "((price_list_id IS NULL) AND (deleted_at IS NULL) AND (amount IS NOT NULL))"
    t.index ["variant_id"], name: "index_spree_prices_on_variant_id"
  end

  create_table "spree_product_categories", force: :cascade do |t|
    t.bigint "product_id"
    t.bigint "category_id"
    t.integer "position"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["category_id"], name: "index_spree_product_categories_on_category_id"
    t.index ["position"], name: "index_spree_product_categories_on_position"
    t.index ["product_id", "category_id"], name: "index_spree_product_categories_on_product_id_and_category_id", unique: true
    t.index ["product_id"], name: "index_spree_product_categories_on_product_id"
  end

  create_table "spree_product_collections", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "collection_id", null: false
    t.integer "position"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "source"
    t.index ["collection_id", "product_id"], name: "index_product_collections_on_collection_and_product", unique: true
    t.index ["collection_id"], name: "index_spree_product_collections_on_collection_id"
    t.index ["product_id"], name: "index_spree_product_collections_on_product_id"
  end

  create_table "spree_product_market_availabilities", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "market_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["market_id"], name: "index_spree_product_market_availabilities_on_market_id"
    t.index ["product_id", "market_id"], name: "index_spree_product_market_availabilities_on_product_and_market", unique: true
  end

  create_table "spree_product_option_types", force: :cascade do |t|
    t.integer "position"
    t.bigint "product_id"
    t.bigint "option_type_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["option_type_id"], name: "index_spree_product_option_types_on_option_type_id"
    t.index ["position"], name: "index_spree_product_option_types_on_position"
    t.index ["product_id"], name: "index_spree_product_option_types_on_product_id"
  end

  create_table "spree_product_promotion_rules", force: :cascade do |t|
    t.bigint "product_id"
    t.bigint "promotion_rule_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["product_id", "promotion_rule_id"], name: "idx_on_product_id_promotion_rule_id_aaea0385c9", unique: true
    t.index ["product_id"], name: "index_products_promotion_rules_on_product_id"
    t.index ["promotion_rule_id", "product_id"], name: "index_products_promotion_rules_on_promotion_rule_and_product"
  end

  create_table "spree_product_publications", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "channel_id", null: false
    t.datetime "published_at"
    t.datetime "unpublished_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "announced"
    t.index ["announced", "unpublished_at", "published_at"], name: "index_spree_product_publications_on_announcement"
    t.index ["channel_id"], name: "index_spree_product_publications_on_channel_id"
    t.index ["product_id", "channel_id"], name: "index_spree_product_publications_on_product_and_channel", unique: true
    t.index ["product_id"], name: "index_spree_product_publications_on_product_id"
  end

  create_table "spree_product_submissions", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.string "status", null: false
    t.bigint "submitted_by_id"
    t.bigint "reviewed_by_id"
    t.datetime "reviewed_at"
    t.text "review_note"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id", "created_at"], name: "index_spree_product_submissions_on_product_id_and_created_at"
    t.index ["product_id"], name: "index_spree_product_submissions_on_product_id"
    t.index ["reviewed_by_id"], name: "index_spree_product_submissions_on_reviewed_by_id"
    t.index ["submitted_by_id"], name: "index_spree_product_submissions_on_submitted_by_id"
  end

  create_table "spree_product_translations", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "locale", null: false
    t.bigint "spree_product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "meta_description"
    t.string "meta_keywords"
    t.string "meta_title"
    t.string "slug"
    t.datetime "deleted_at", precision: nil
    t.index ["deleted_at"], name: "index_spree_product_translations_on_deleted_at"
    t.index ["locale", "slug"], name: "unique_slug_per_locale", unique: true
    t.index ["locale"], name: "index_spree_product_translations_on_locale"
    t.index ["spree_product_id", "locale"], name: "unique_product_id_per_locale", unique: true
  end

  create_table "spree_product_type_categories", force: :cascade do |t|
    t.bigint "category_id"
    t.bigint "product_type_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["category_id"], name: "index_product_type_categories_on_category_id"
    t.index ["product_type_id", "category_id"], name: "index_product_type_categories_uniqueness", unique: true
  end

  create_table "spree_product_type_custom_field_definitions", force: :cascade do |t|
    t.bigint "product_type_id", null: false
    t.bigint "custom_field_definition_id", null: false
    t.boolean "required", default: false, null: false
    t.integer "sort_order", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["custom_field_definition_id"], name: "idx_on_custom_field_definition_id_8b23a96514"
    t.index ["product_type_id", "custom_field_definition_id"], name: "idx_product_type_cf_defs_unique", unique: true
  end

  create_table "spree_product_type_translations", force: :cascade do |t|
    t.string "name"
    t.string "locale", null: false
    t.bigint "spree_product_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_spree_product_type_translations_on_locale"
    t.index ["spree_product_type_id", "locale"], name: "index_product_type_translations_on_product_type_and_locale", unique: true
  end

  create_table "spree_product_types", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "metadata"
    t.bigint "store_id"
    t.integer "products_count", default: 0, null: false
    t.bigint "delivery_profile_id"
    t.index ["delivery_profile_id"], name: "index_spree_product_types_on_delivery_profile_id"
    t.index ["store_id"], name: "index_spree_product_types_on_store_id"
  end

  create_table "spree_products", force: :cascade do |t|
    t.string "name", default: "", null: false
    t.text "description"
    t.datetime "available_on", precision: nil
    t.datetime "deleted_at", precision: nil
    t.string "slug"
    t.text "meta_description"
    t.string "meta_keywords"
    t.bigint "tax_category_id"
    t.bigint "delivery_profile_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "promotionable", default: true
    t.string "meta_title"
    t.datetime "discontinue_on", precision: nil
    t.jsonb "metadata"
    t.string "status", default: "draft", null: false
    t.datetime "make_active_at", precision: nil
    t.integer "variant_count", default: 0, null: false
    t.integer "categories_count", default: 0, null: false
    t.integer "media_count", default: 0, null: false
    t.bigint "primary_media_id"
    t.bigint "store_id"
    t.integer "units_sold_count", default: 0, null: false
    t.decimal "revenue", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "default_variant_id"
    t.integer "collections_count", default: 0, null: false
    t.bigint "product_type_id"
    t.bigint "seller_id"
    t.string "market_availability"
    t.boolean "gift_card", default: false, null: false
    t.index ["available_on"], name: "index_spree_products_on_available_on"
    t.index ["categories_count"], name: "index_spree_products_on_categories_count"
    t.index ["default_variant_id"], name: "index_spree_products_on_default_variant_id"
    t.index ["deleted_at"], name: "index_spree_products_on_deleted_at"
    t.index ["delivery_profile_id"], name: "index_spree_products_on_delivery_profile_id"
    t.index ["discontinue_on"], name: "index_spree_products_on_discontinue_on"
    t.index ["gift_card"], name: "index_spree_products_on_gift_card"
    t.index ["make_active_at"], name: "index_spree_products_on_make_active_at"
    t.index ["market_availability"], name: "index_spree_products_on_market_availability", where: "(market_availability IS NOT NULL)"
    t.index ["media_count"], name: "index_spree_products_on_media_count"
    t.index ["name"], name: "index_spree_products_on_name"
    t.index ["primary_media_id"], name: "index_spree_products_on_primary_media_id"
    t.index ["product_type_id"], name: "index_spree_products_on_product_type_id"
    t.index ["promotionable"], name: "index_spree_products_on_promotionable"
    t.index ["seller_id"], name: "index_spree_products_on_seller_id"
    t.index ["slug"], name: "index_spree_products_on_slug", unique: true
    t.index ["status", "deleted_at"], name: "index_spree_products_on_status_and_deleted_at"
    t.index ["status"], name: "index_spree_products_on_status"
    t.index ["store_id", "units_sold_count"], name: "index_spree_products_on_store_id_and_units_sold_count"
    t.index ["store_id"], name: "index_spree_products_on_store_id"
    t.index ["tax_category_id"], name: "index_spree_products_on_tax_category_id"
    t.index ["variant_count"], name: "index_spree_products_on_variant_count"
  end

  create_table "spree_products_stores", force: :cascade do |t|
    t.bigint "product_id"
    t.bigint "store_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "units_sold_count", default: 0, null: false
    t.decimal "revenue", precision: 19, scale: 4, default: "0.0", null: false
    t.index ["product_id", "store_id"], name: "index_spree_products_stores_on_product_id_and_store_id", unique: true
    t.index ["product_id"], name: "index_spree_products_stores_on_product_id"
    t.index ["store_id", "revenue"], name: "index_products_stores_on_store_and_revenue"
    t.index ["store_id", "units_sold_count"], name: "index_products_stores_on_store_and_units_sold"
    t.index ["store_id"], name: "index_spree_products_stores_on_store_id"
  end

  create_table "spree_promotion_action_line_items", force: :cascade do |t|
    t.bigint "promotion_action_id"
    t.bigint "variant_id"
    t.integer "quantity", default: 1
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["promotion_action_id", "variant_id"], name: "idx_on_promotion_action_id_variant_id_90d181a88a", unique: true
    t.index ["promotion_action_id"], name: "index_spree_promotion_action_line_items_on_promotion_action_id"
    t.index ["variant_id"], name: "index_spree_promotion_action_line_items_on_variant_id"
  end

  create_table "spree_promotion_actions", force: :cascade do |t|
    t.bigint "promotion_id"
    t.integer "position"
    t.string "type"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["deleted_at"], name: "index_spree_promotion_actions_on_deleted_at"
    t.index ["id", "type"], name: "index_spree_promotion_actions_on_id_and_type"
    t.index ["promotion_id"], name: "index_spree_promotion_actions_on_promotion_id"
  end

  create_table "spree_promotion_categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "code"
  end

  create_table "spree_promotion_rule_categories", force: :cascade do |t|
    t.bigint "category_id"
    t.bigint "promotion_rule_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["category_id", "promotion_rule_id"], name: "idx_on_category_id_promotion_rule_id_530c96f872", unique: true
    t.index ["category_id"], name: "index_spree_promotion_rule_categories_on_category_id"
    t.index ["promotion_rule_id"], name: "index_spree_promotion_rule_categories_on_promotion_rule_id"
  end

  create_table "spree_promotion_rule_collections", force: :cascade do |t|
    t.bigint "promotion_rule_id", null: false
    t.bigint "collection_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["collection_id"], name: "index_spree_promotion_rule_collections_on_collection_id"
    t.index ["promotion_rule_id", "collection_id"], name: "index_promotion_rule_collections_on_rule_and_collection", unique: true
    t.index ["promotion_rule_id"], name: "index_spree_promotion_rule_collections_on_promotion_rule_id"
  end

  create_table "spree_promotion_rule_users", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "promotion_rule_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["customer_id", "promotion_rule_id"], name: "idx_on_customer_id_promotion_rule_id_90bd732c00", unique: true
    t.index ["customer_id", "promotion_rule_id"], name: "index_promotion_rules_users_on_user_id_and_promotion_rule_id"
    t.index ["promotion_rule_id"], name: "index_promotion_rules_users_on_promotion_rule_id"
  end

  create_table "spree_promotion_rules", force: :cascade do |t|
    t.bigint "promotion_id"
    t.bigint "user_id"
    t.bigint "product_group_id"
    t.string "type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "code"
    t.jsonb "preferences"
    t.index ["product_group_id"], name: "index_promotion_rules_on_product_group_id"
    t.index ["promotion_id", "type"], name: "index_spree_promotion_rules_on_promotion_id_and_type", unique: true
    t.index ["promotion_id"], name: "index_spree_promotion_rules_on_promotion_id"
    t.index ["user_id"], name: "index_promotion_rules_on_user_id"
  end

  create_table "spree_promotions", force: :cascade do |t|
    t.string "description"
    t.datetime "expires_at", precision: nil
    t.datetime "starts_at", precision: nil
    t.string "name"
    t.string "type"
    t.integer "usage_limit"
    t.string "match_policy", default: "all"
    t.string "code"
    t.boolean "advertise", default: false
    t.string "path"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "promotion_category_id"
    t.jsonb "metadata"
    t.string "code_prefix"
    t.integer "number_of_codes"
    t.integer "kind", default: 0
    t.boolean "multi_codes", default: false
    t.bigint "store_id"
    t.index ["advertise"], name: "index_spree_promotions_on_advertise"
    t.index ["code"], name: "index_spree_promotions_on_code"
    t.index ["expires_at"], name: "index_spree_promotions_on_expires_at"
    t.index ["id", "type"], name: "index_spree_promotions_on_id_and_type"
    t.index ["kind"], name: "index_spree_promotions_on_kind"
    t.index ["path"], name: "index_spree_promotions_on_path"
    t.index ["promotion_category_id"], name: "index_spree_promotions_on_promotion_category_id"
    t.index ["starts_at"], name: "index_spree_promotions_on_starts_at"
    t.index ["store_id"], name: "index_spree_promotions_on_store_id"
  end

  create_table "spree_promotions_stores", force: :cascade do |t|
    t.bigint "promotion_id"
    t.bigint "store_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["promotion_id", "store_id"], name: "index_spree_promotions_stores_on_promotion_id_and_store_id", unique: true
    t.index ["promotion_id"], name: "index_spree_promotions_stores_on_promotion_id"
    t.index ["store_id"], name: "index_spree_promotions_stores_on_store_id"
  end

  create_table "spree_purchase_order_items", force: :cascade do |t|
    t.bigint "purchase_order_id", null: false
    t.bigint "variant_id", null: false
    t.integer "quantity_ordered", default: 0, null: false
    t.integer "quantity_received", default: 0, null: false
    t.decimal "unit_cost", precision: 19, scale: 4, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "quantity_rejected", default: 0, null: false
    t.index ["purchase_order_id", "variant_id"], name: "idx_purchase_order_items_unique", unique: true
    t.index ["purchase_order_id"], name: "index_spree_purchase_order_items_on_purchase_order_id"
    t.index ["variant_id"], name: "index_spree_purchase_order_items_on_variant_id"
  end

  create_table "spree_purchase_orders", force: :cascade do |t|
    t.string "number", null: false
    t.string "status"
    t.string "currency", null: false
    t.string "reference"
    t.bigint "supplier_id", null: false
    t.bigint "store_id", null: false
    t.bigint "destination_location_id", null: false
    t.date "expected_at"
    t.datetime "ordered_at"
    t.datetime "received_at"
    t.text "notes"
    t.bigint "created_by_id"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.date "cancel_by"
    t.datetime "closed_short_at"
    t.text "close_reason"
    t.index ["destination_location_id"], name: "index_spree_purchase_orders_on_destination_location_id"
    t.index ["number"], name: "index_spree_purchase_orders_on_number", unique: true
    t.index ["status"], name: "index_spree_purchase_orders_on_status"
    t.index ["store_id"], name: "index_spree_purchase_orders_on_store_id"
    t.index ["supplier_id"], name: "index_spree_purchase_orders_on_supplier_id"
  end

  create_table "spree_refresh_tokens", force: :cascade do |t|
    t.string "token", null: false
    t.string "user_type", null: false
    t.bigint "user_id", null: false
    t.datetime "expires_at", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "audience"
    t.index ["expires_at"], name: "index_spree_refresh_tokens_on_expires_at"
    t.index ["token"], name: "index_spree_refresh_tokens_on_token", unique: true
    t.index ["user_type", "user_id"], name: "idx_refresh_tokens_user"
    t.index ["user_type", "user_id"], name: "index_spree_refresh_tokens_on_user"
  end

  create_table "spree_refund_reasons", force: :cascade do |t|
    t.string "name"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "store_id", null: false
    t.index ["store_id", "name"], name: "index_spree_refund_reasons_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_refund_reasons_on_store_id"
  end

  create_table "spree_refunds", force: :cascade do |t|
    t.bigint "payment_id"
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.string "transaction_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "refund_reason_id"
    t.bigint "reimbursement_id"
    t.jsonb "metadata"
    t.bigint "refunder_id"
    t.string "originator_type"
    t.bigint "originator_id"
    t.bigint "order_id"
    t.string "refunder_type"
    t.decimal "tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.string "status"
    t.string "failure_reason"
    t.index ["order_id"], name: "index_spree_refunds_on_order_id"
    t.index ["originator_type", "originator_id"], name: "index_spree_refunds_on_originator"
    t.index ["payment_id"], name: "index_spree_refunds_on_payment_id"
    t.index ["refund_reason_id"], name: "index_refunds_on_refund_reason_id"
    t.index ["refunder_id"], name: "index_spree_refunds_on_refunder_id"
    t.index ["refunder_type", "refunder_id"], name: "index_spree_refunds_on_refunder_actor"
    t.index ["reimbursement_id"], name: "index_spree_refunds_on_reimbursement_id"
    t.index ["transaction_id"], name: "index_spree_refunds_on_transaction_id"
  end

  create_table "spree_reimbursement_credits", force: :cascade do |t|
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "reimbursement_id"
    t.bigint "creditable_id"
    t.string "creditable_type"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["creditable_id", "creditable_type"], name: "index_reimbursement_credits_on_creditable_id_and_type"
    t.index ["reimbursement_id"], name: "index_spree_reimbursement_credits_on_reimbursement_id"
  end

  create_table "spree_reimbursement_types", force: :cascade do |t|
    t.string "name"
    t.boolean "active", default: true
    t.boolean "mutable", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "type"
    t.index ["name"], name: "index_spree_reimbursement_types_on_name", unique: true
    t.index ["type"], name: "index_spree_reimbursement_types_on_type"
  end

  create_table "spree_reimbursements", force: :cascade do |t|
    t.string "number"
    t.string "reimbursement_status"
    t.bigint "customer_return_id"
    t.bigint "order_id"
    t.decimal "total", precision: 19, scale: 4
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "performed_by_id"
    t.index ["customer_return_id"], name: "index_spree_reimbursements_on_customer_return_id"
    t.index ["number"], name: "index_spree_reimbursements_on_number", unique: true
    t.index ["order_id"], name: "index_spree_reimbursements_on_order_id"
    t.index ["performed_by_id"], name: "index_spree_reimbursements_on_performed_by_id"
  end

  create_table "spree_reports", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "user_id"
    t.string "type"
    t.string "currency"
    t.datetime "date_from", precision: nil
    t.datetime "date_to", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id"], name: "index_spree_reports_on_store_id"
    t.index ["user_id"], name: "index_spree_reports_on_user_id"
  end

  create_table "spree_return_authorizations", force: :cascade do |t|
    t.string "number"
    t.string "state"
    t.bigint "order_id"
    t.text "memo"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.bigint "stock_location_id"
    t.bigint "return_authorization_reason_id"
    t.index ["number"], name: "index_spree_return_authorizations_on_number", unique: true
    t.index ["order_id"], name: "index_spree_return_authorizations_on_order_id"
    t.index ["return_authorization_reason_id"], name: "index_return_authorizations_on_return_authorization_reason_id"
    t.index ["stock_location_id"], name: "index_spree_return_authorizations_on_stock_location_id"
  end

  create_table "spree_return_items", force: :cascade do |t|
    t.bigint "return_authorization_id"
    t.bigint "fulfillment_item_id"
    t.bigint "exchange_variant_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "pre_tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.string "reception_status"
    t.string "acceptance_status"
    t.bigint "customer_return_id"
    t.bigint "reimbursement_id"
    t.text "acceptance_status_errors"
    t.bigint "preferred_reimbursement_type_id"
    t.bigint "override_reimbursement_type_id"
    t.boolean "resellable", default: true, null: false
    t.index ["customer_return_id"], name: "index_return_items_on_customer_return_id"
    t.index ["exchange_variant_id"], name: "index_spree_return_items_on_exchange_variant_id"
    t.index ["fulfillment_item_id"], name: "index_spree_return_items_on_fulfillment_item_id"
    t.index ["override_reimbursement_type_id"], name: "index_spree_return_items_on_override_reimbursement_type_id"
    t.index ["preferred_reimbursement_type_id"], name: "index_spree_return_items_on_preferred_reimbursement_type_id"
    t.index ["reimbursement_id"], name: "index_spree_return_items_on_reimbursement_id"
    t.index ["return_authorization_id"], name: "index_spree_return_items_on_return_authorization_id"
  end

  create_table "spree_return_line_items", force: :cascade do |t|
    t.bigint "return_id", null: false
    t.bigint "fulfillment_item_id", null: false
    t.bigint "line_item_id", null: false
    t.bigint "variant_id", null: false
    t.integer "quantity", default: 1, null: false
    t.integer "received_quantity", default: 0, null: false
    t.decimal "pre_tax_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.boolean "resellable", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "included_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "additional_tax_total", precision: 19, scale: 4, default: "0.0", null: false
    t.integer "resellable_quantity", default: 0, null: false
    t.index ["fulfillment_item_id"], name: "index_spree_return_line_items_on_fulfillment_item_id"
    t.index ["line_item_id"], name: "index_spree_return_line_items_on_line_item_id"
    t.index ["return_id"], name: "index_spree_return_line_items_on_return_id"
    t.index ["variant_id"], name: "index_spree_return_line_items_on_variant_id"
  end

  create_table "spree_return_reasons", force: :cascade do |t|
    t.string "name"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "store_id", null: false
    t.index ["store_id", "name"], name: "index_spree_return_reasons_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_return_reasons_on_store_id"
  end

  create_table "spree_returns", force: :cascade do |t|
    t.string "number", null: false
    t.bigint "store_id", null: false
    t.bigint "order_id", null: false
    t.bigint "stock_location_id", null: false
    t.bigint "reason_id"
    t.bigint "created_by_id"
    t.string "status", null: false
    t.text "memo"
    t.datetime "approved_at"
    t.datetime "received_at"
    t.datetime "refunded_at"
    t.datetime "canceled_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "created_by_type"
    t.string "refund_completion"
    t.index ["created_by_id"], name: "index_spree_returns_on_created_by_id"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_returns_on_created_by_actor"
    t.index ["number"], name: "index_spree_returns_on_number", unique: true
    t.index ["order_id"], name: "index_spree_returns_on_order_id"
    t.index ["reason_id"], name: "index_spree_returns_on_reason_id"
    t.index ["status"], name: "index_spree_returns_on_status"
    t.index ["stock_location_id"], name: "index_spree_returns_on_stock_location_id"
    t.index ["store_id"], name: "index_spree_returns_on_store_id"
  end

  create_table "spree_role_users", force: :cascade do |t|
    t.bigint "role_id"
    t.bigint "user_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "user_type", null: false
    t.bigint "invitation_id"
    t.index ["invitation_id"], name: "index_spree_role_users_on_invitation_id"
    t.index ["role_id"], name: "index_spree_role_users_on_role_id"
    t.index ["user_id"], name: "index_spree_role_users_on_user_id"
    t.index ["user_type", "user_id", "role_id"], name: "index_spree_role_users_on_user_and_role", unique: true
    t.index ["user_type"], name: "index_spree_role_users_on_user_type"
  end

  create_table "spree_roles", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "description"
    t.boolean "mutable", default: true, null: false
    t.jsonb "permissions"
    t.string "resource_type", null: false
    t.bigint "resource_id", null: false
    t.index ["resource_type", "resource_id", "name"], name: "index_spree_roles_on_resource_and_name", unique: true
  end

  create_table "spree_saved_reports", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "user_id"
    t.string "name", null: false
    t.text "description"
    t.jsonb "query", null: false
    t.boolean "seeded", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index "store_id, lower((name)::text)", name: "index_spree_saved_reports_on_store_and_lower_name", unique: true
    t.index ["user_id"], name: "index_spree_saved_reports_on_user_id"
  end

  create_table "spree_seller_payouts", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "seller_id", null: false
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency", null: false
    t.string "status", null: false
    t.datetime "period_start"
    t.datetime "period_end"
    t.string "provider", null: false
    t.string "reference"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider", "reference"], name: "index_seller_payouts_on_provider_reference", unique: true, where: "(reference IS NOT NULL)"
    t.index ["seller_id", "created_at"], name: "index_spree_seller_payouts_on_seller_id_and_created_at"
    t.index ["seller_id", "currency", "status"], name: "idx_on_seller_id_currency_status_2cb0739591"
    t.index ["seller_id"], name: "index_spree_seller_payouts_on_seller_id"
    t.index ["store_id"], name: "index_spree_seller_payouts_on_store_id"
  end

  create_table "spree_seller_requirement_custom_fields", force: :cascade do |t|
    t.bigint "seller_requirement_id", null: false
    t.bigint "custom_field_definition_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["custom_field_definition_id"], name: "idx_on_custom_field_definition_id_7687001add"
    t.index ["seller_requirement_id", "custom_field_definition_id"], name: "idx_seller_requirement_custom_fields_uniqueness", unique: true
  end

  create_table "spree_seller_requirement_submissions", force: :cascade do |t|
    t.bigint "seller_id", null: false
    t.bigint "seller_requirement_id", null: false
    t.string "status", null: false
    t.bigint "submitted_by_id"
    t.bigint "reviewed_by_id"
    t.datetime "reviewed_at"
    t.text "note"
    t.text "review_note"
    t.string "reference"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["reviewed_by_id"], name: "index_spree_seller_requirement_submissions_on_reviewed_by_id"
    t.index ["seller_id", "seller_requirement_id", "created_at"], name: "index_seller_requirement_submissions_on_pair_and_date"
    t.index ["seller_id"], name: "index_spree_seller_requirement_submissions_on_seller_id"
    t.index ["seller_requirement_id"], name: "idx_on_seller_requirement_id_9d30ae5c62"
    t.index ["submitted_by_id"], name: "index_spree_seller_requirement_submissions_on_submitted_by_id"
  end

  create_table "spree_seller_requirements", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "type", null: false
    t.string "name"
    t.text "description"
    t.integer "position", default: 0, null: false
    t.boolean "active", default: true, null: false
    t.boolean "required", default: true, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "preferences"
    t.index ["store_id", "position"], name: "index_spree_seller_requirements_on_store_id_and_position"
    t.index ["store_id", "type"], name: "index_spree_seller_requirements_on_store_id_and_type"
    t.index ["store_id"], name: "index_spree_seller_requirements_on_store_id"
  end

  create_table "spree_seller_transfers", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.bigint "seller_id", null: false
    t.bigint "order_id", null: false
    t.bigint "payout_id"
    t.bigint "reversed_from_id"
    t.bigint "refund_id"
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency", null: false
    t.string "kind", null: false
    t.string "status", null: false
    t.string "provider", null: false
    t.string "reference"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "settled_amount", precision: 19, scale: 4, null: false
    t.string "settled_currency", null: false
    t.index ["order_id"], name: "index_seller_transfers_on_order_earning", unique: true, where: "((kind)::text = 'earning'::text)"
    t.index ["order_id"], name: "index_spree_seller_transfers_on_order_id"
    t.index ["payout_id"], name: "index_spree_seller_transfers_on_payout_id"
    t.index ["provider", "reference"], name: "index_seller_transfers_on_provider_reference", unique: true, where: "(reference IS NOT NULL)"
    t.index ["refund_id"], name: "index_seller_transfers_on_refund", unique: true
    t.index ["reversed_from_id"], name: "index_spree_seller_transfers_on_reversed_from_id"
    t.index ["seller_id", "created_at"], name: "index_spree_seller_transfers_on_seller_id_and_created_at"
    t.index ["seller_id", "currency", "status"], name: "idx_on_seller_id_currency_status_fefa3626f6"
    t.index ["seller_id", "settled_currency", "status"], name: "index_seller_transfers_on_seller_and_settled_currency"
    t.index ["seller_id"], name: "index_spree_seller_transfers_on_seller_id"
    t.index ["store_id"], name: "index_spree_seller_transfers_on_store_id"
  end

  create_table "spree_seller_translations", force: :cascade do |t|
    t.string "name"
    t.text "about"
    t.string "locale", null: false
    t.bigint "spree_seller_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.index ["locale"], name: "index_spree_seller_translations_on_locale"
    t.index ["spree_seller_id", "locale"], name: "index_seller_translations_on_seller_and_locale", unique: true
  end

  create_table "spree_sellers", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "slug", null: false
    t.string "status", null: false
    t.string "contact_email"
    t.string "billing_email"
    t.text "about"
    t.bigint "billing_address_id"
    t.datetime "terms_accepted_at"
    t.datetime "holiday_mode_until"
    t.string "payouts_schedule_interval"
    t.decimal "minimum_payout_amount", precision: 19, scale: 4
    t.string "tax_remittance", default: "seller", null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at"
    t.string "legal_name"
    t.string "registration_number"
    t.datetime "payouts_enabled_at"
    t.index ["billing_address_id"], name: "index_spree_sellers_on_billing_address_id"
    t.index ["deleted_at"], name: "index_spree_sellers_on_deleted_at"
    t.index ["store_id", "slug"], name: "index_spree_sellers_on_store_id_and_slug", unique: true
    t.index ["store_id", "status"], name: "index_spree_sellers_on_store_id_and_status"
    t.index ["store_id"], name: "index_spree_sellers_on_store_id"
  end

  create_table "spree_shipping_labels", force: :cascade do |t|
    t.string "owner_type", null: false
    t.bigint "owner_id", null: false
    t.bigint "store_id", null: false
    t.bigint "integration_id"
    t.string "source", null: false
    t.string "external_id"
    t.string "carrier"
    t.string "service"
    t.string "tracking_number"
    t.decimal "cost", precision: 19, scale: 4, default: "0.0", null: false
    t.string "currency"
    t.string "format"
    t.string "status", null: false
    t.datetime "refunded_at"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["integration_id"], name: "index_spree_shipping_labels_on_integration_id"
    t.index ["owner_type", "owner_id"], name: "index_spree_shipping_labels_on_active_owner", unique: true, where: "((status)::text <> 'refunded'::text)"
    t.index ["owner_type", "owner_id"], name: "index_spree_shipping_labels_on_owner"
    t.index ["owner_type", "owner_id"], name: "index_spree_shipping_labels_on_owner_type_and_owner_id"
    t.index ["store_id"], name: "index_spree_shipping_labels_on_store_id"
  end

  create_table "spree_shipping_method_categories", force: :cascade do |t|
    t.bigint "shipping_method_id", null: false
    t.bigint "shipping_category_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["shipping_category_id", "shipping_method_id"], name: "unique_spree_shipping_method_categories", unique: true
    t.index ["shipping_category_id"], name: "index_spree_shipping_method_categories_on_shipping_category_id"
    t.index ["shipping_method_id"], name: "index_spree_shipping_method_categories_on_shipping_method_id"
  end

  create_table "spree_state_changes", force: :cascade do |t|
    t.string "name"
    t.string "previous_state"
    t.bigint "stateful_id"
    t.bigint "user_id"
    t.string "stateful_type"
    t.string "next_state"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["stateful_id", "stateful_type"], name: "index_spree_state_changes_on_stateful_id_and_stateful_type"
  end

  create_table "spree_states", force: :cascade do |t|
    t.string "name"
    t.string "abbr"
    t.bigint "country_id"
    t.datetime "updated_at", precision: nil
    t.datetime "created_at", precision: nil
    t.index ["country_id", "abbr"], name: "index_spree_states_on_country_id_and_abbr", unique: true
    t.index ["country_id"], name: "index_spree_states_on_country_id"
  end

  create_table "spree_stock_levels", force: :cascade do |t|
    t.bigint "stock_location_id"
    t.bigint "variant_id"
    t.integer "count_on_hand", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "backorderable", default: false
    t.datetime "deleted_at", precision: nil
    t.jsonb "metadata"
    t.integer "allocated_count", default: 0, null: false
    t.integer "reserved_count", default: 0, null: false
    t.integer "incoming_count", default: 0, null: false
    t.index ["backorderable"], name: "index_spree_stock_levels_on_backorderable"
    t.index ["deleted_at"], name: "index_spree_stock_levels_on_deleted_at"
    t.index ["stock_location_id", "variant_id", "deleted_at"], name: "stock_level_by_loc_var_id_deleted_at", unique: true
    t.index ["stock_location_id", "variant_id"], name: "stock_level_by_loc_and_var_id"
    t.index ["stock_location_id"], name: "index_spree_stock_levels_on_stock_location_id"
    t.index ["variant_id", "stock_location_id"], name: "index_spree_stock_levels_unique_without_deleted_at", unique: true, where: "(deleted_at IS NULL)"
    t.index ["variant_id"], name: "index_spree_stock_levels_on_variant_id"
  end

  create_table "spree_stock_locations", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "default", default: false, null: false
    t.string "address1"
    t.string "address2"
    t.string "city"
    t.bigint "state_id"
    t.string "state_name"
    t.bigint "country_id"
    t.string "zipcode"
    t.string "phone"
    t.boolean "active", default: true
    t.boolean "backorderable_default", default: false
    t.boolean "propagate_all_variants", default: false
    t.string "admin_name"
    t.datetime "deleted_at", precision: nil
    t.string "company"
    t.string "kind", default: "warehouse", null: false
    t.boolean "pickup_enabled", default: false, null: false
    t.string "pickup_stock_policy", default: "local", null: false
    t.integer "pickup_ready_in_minutes"
    t.text "pickup_instructions"
    t.bigint "store_id"
    t.string "country_code"
    t.string "state_code"
    t.bigint "seller_id"
    t.boolean "returns_enabled", default: true, null: false
    t.index ["active"], name: "index_spree_stock_locations_on_active"
    t.index ["backorderable_default"], name: "index_spree_stock_locations_on_backorderable_default"
    t.index ["country_id"], name: "index_spree_stock_locations_on_country_id"
    t.index ["deleted_at"], name: "index_spree_stock_locations_on_deleted_at"
    t.index ["kind"], name: "index_spree_stock_locations_on_kind"
    t.index ["pickup_enabled"], name: "index_spree_stock_locations_on_pickup_enabled"
    t.index ["propagate_all_variants"], name: "index_spree_stock_locations_on_propagate_all_variants"
    t.index ["returns_enabled"], name: "index_spree_stock_locations_on_returns_enabled"
    t.index ["seller_id"], name: "index_spree_stock_locations_on_seller_id"
    t.index ["state_id"], name: "index_spree_stock_locations_on_state_id"
    t.index ["store_id"], name: "index_spree_stock_locations_on_store_id"
  end

  create_table "spree_stock_movements", force: :cascade do |t|
    t.bigint "stock_level_id"
    t.integer "quantity", default: 0
    t.string "action"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "originator_type"
    t.bigint "originator_id"
    t.string "kind"
    t.string "reason"
    t.bigint "order_id"
    t.bigint "fulfillment_id"
    t.bigint "return_id"
    t.bigint "exchange_id"
    t.bigint "stock_transfer_id"
    t.bigint "purchase_order_id"
    t.decimal "unit_cost", precision: 19, scale: 4
    t.bigint "stock_receipt_id"
    t.index ["exchange_id"], name: "index_spree_stock_movements_on_exchange_id"
    t.index ["fulfillment_id"], name: "index_spree_stock_movements_on_fulfillment_id"
    t.index ["kind"], name: "index_spree_stock_movements_on_kind"
    t.index ["order_id"], name: "index_spree_stock_movements_on_order_id"
    t.index ["originator_id", "originator_type"], name: "index_stock_movements_on_originator_id_and_originator_type"
    t.index ["purchase_order_id"], name: "index_spree_stock_movements_on_purchase_order_id"
    t.index ["return_id"], name: "index_spree_stock_movements_on_return_id"
    t.index ["stock_level_id", "created_at"], name: "index_spree_stock_movements_on_stock_level_id_and_created_at"
    t.index ["stock_level_id"], name: "index_spree_stock_movements_on_stock_level_id"
    t.index ["stock_receipt_id"], name: "index_spree_stock_movements_on_stock_receipt_id"
    t.index ["stock_transfer_id"], name: "index_spree_stock_movements_on_stock_transfer_id"
  end

  create_table "spree_stock_receipt_items", force: :cascade do |t|
    t.bigint "stock_receipt_id", null: false
    t.string "line_type", null: false
    t.bigint "line_id", null: false
    t.integer "quantity_accepted", default: 0, null: false
    t.integer "quantity_rejected", default: 0, null: false
    t.string "rejection_reason"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["line_type", "line_id"], name: "index_spree_stock_receipt_items_on_line"
    t.index ["stock_receipt_id"], name: "index_spree_stock_receipt_items_on_stock_receipt_id"
  end

  create_table "spree_stock_receipts", force: :cascade do |t|
    t.string "number", null: false
    t.bigint "store_id", null: false
    t.string "receivable_type", null: false
    t.bigint "receivable_id", null: false
    t.string "reference"
    t.datetime "received_at", null: false
    t.bigint "received_by_id"
    t.text "notes"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "received_by_type"
    t.index ["number"], name: "index_spree_stock_receipts_on_number", unique: true
    t.index ["receivable_type", "receivable_id"], name: "index_spree_stock_receipts_on_receivable"
    t.index ["received_by_id"], name: "index_spree_stock_receipts_on_received_by_id"
    t.index ["received_by_type", "received_by_id"], name: "index_spree_stock_receipts_on_received_by_actor"
    t.index ["store_id"], name: "index_spree_stock_receipts_on_store_id"
  end

  create_table "spree_stock_reservations", force: :cascade do |t|
    t.bigint "stock_level_id", null: false
    t.bigint "line_item_id", null: false
    t.bigint "order_id"
    t.integer "quantity", null: false
    t.datetime "expires_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "cart_id"
    t.index ["cart_id"], name: "index_spree_stock_reservations_on_cart_id"
    t.index ["expires_at"], name: "index_spree_stock_reservations_on_expires_at"
    t.index ["line_item_id"], name: "index_spree_stock_reservations_on_line_item_id"
    t.index ["order_id"], name: "index_spree_stock_reservations_on_order_id"
    t.index ["stock_level_id", "expires_at"], name: "idx_on_stock_level_id_expires_at_e64b0c98f8"
    t.index ["stock_level_id", "line_item_id"], name: "idx_stock_reservations_level_line_item", unique: true
  end

  create_table "spree_stock_transfer_items", force: :cascade do |t|
    t.bigint "stock_transfer_id", null: false
    t.bigint "variant_id", null: false
    t.integer "quantity_shipped", default: 0, null: false
    t.integer "quantity_received", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "quantity_rejected", default: 0, null: false
    t.index ["stock_transfer_id", "variant_id"], name: "idx_stock_transfer_items_unique", unique: true
    t.index ["stock_transfer_id"], name: "index_spree_stock_transfer_items_on_stock_transfer_id"
    t.index ["variant_id"], name: "index_spree_stock_transfer_items_on_variant_id"
  end

  create_table "spree_stock_transfers", force: :cascade do |t|
    t.string "reference"
    t.bigint "source_location_id"
    t.bigint "destination_location_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "number"
    t.jsonb "metadata"
    t.bigint "store_id"
    t.string "status"
    t.datetime "shipped_at"
    t.datetime "received_at"
    t.text "notes"
    t.bigint "created_by_id"
    t.datetime "deleted_at"
    t.datetime "closed_short_at"
    t.text "close_reason"
    t.index ["deleted_at"], name: "index_spree_stock_transfers_on_deleted_at"
    t.index ["destination_location_id"], name: "index_spree_stock_transfers_on_destination_location_id"
    t.index ["number"], name: "index_spree_stock_transfers_on_number", unique: true
    t.index ["source_location_id"], name: "index_spree_stock_transfers_on_source_location_id"
    t.index ["status"], name: "index_spree_stock_transfers_on_status"
    t.index ["store_id"], name: "index_spree_stock_transfers_on_store_id"
  end

  create_table "spree_store_credit_categories", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "spree_store_credit_events", force: :cascade do |t|
    t.bigint "store_credit_id", null: false
    t.string "action", null: false
    t.decimal "amount", precision: 19, scale: 4
    t.string "authorization_code", null: false
    t.decimal "user_total_amount", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "originator_id"
    t.string "originator_type"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["originator_id", "originator_type"], name: "spree_store_credit_events_originator"
    t.index ["store_credit_id"], name: "index_spree_store_credit_events_on_store_credit_id"
  end

  create_table "spree_store_credit_types", force: :cascade do |t|
    t.string "name"
    t.integer "priority"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["priority"], name: "index_spree_store_credit_types_on_priority"
  end

  create_table "spree_store_credits", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "category_id"
    t.bigint "created_by_id"
    t.decimal "amount", precision: 19, scale: 4, default: "0.0", null: false
    t.decimal "amount_used", precision: 19, scale: 4, default: "0.0", null: false
    t.text "memo"
    t.datetime "deleted_at", precision: nil
    t.string "currency"
    t.decimal "amount_authorized", precision: 19, scale: 4, default: "0.0", null: false
    t.bigint "originator_id"
    t.string "originator_type"
    t.bigint "type_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "store_id"
    t.jsonb "metadata"
    t.bigint "refunded_order_id"
    t.string "created_by_type"
    t.index ["created_by_type", "created_by_id"], name: "index_spree_store_credits_on_created_by_actor"
    t.index ["customer_id"], name: "index_spree_store_credits_on_customer_id"
    t.index ["deleted_at"], name: "index_spree_store_credits_on_deleted_at"
    t.index ["originator_id", "originator_type"], name: "spree_store_credits_originator"
    t.index ["refunded_order_id"], name: "index_spree_store_credits_on_refunded_order_id"
    t.index ["store_id"], name: "index_spree_store_credits_on_store_id"
    t.index ["type_id"], name: "index_spree_store_credits_on_type_id"
  end

  create_table "spree_store_translations", force: :cascade do |t|
    t.string "name"
    t.text "meta_description"
    t.text "meta_keywords"
    t.string "seo_title"
    t.string "facebook"
    t.string "twitter"
    t.string "instagram"
    t.string "customer_support_email"
    t.text "description"
    t.text "address"
    t.string "contact_phone"
    t.string "new_order_notifications_email"
    t.string "locale", null: false
    t.bigint "spree_store_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "deleted_at", precision: nil
    t.index ["deleted_at"], name: "index_spree_store_translations_on_deleted_at"
    t.index ["locale"], name: "index_spree_store_translations_on_locale"
    t.index ["spree_store_id", "locale"], name: "index_spree_store_translations_on_spree_store_id_locale", unique: true
  end

  create_table "spree_stores", force: :cascade do |t|
    t.string "name"
    t.string "url"
    t.text "meta_description"
    t.text "meta_keywords"
    t.string "seo_title"
    t.string "mail_from_address"
    t.string "default_currency"
    t.string "code"
    t.boolean "default", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "supported_currencies"
    t.string "facebook"
    t.string "twitter"
    t.string "instagram"
    t.string "default_locale"
    t.string "customer_support_email"
    t.bigint "default_country_id"
    t.text "description"
    t.text "address"
    t.string "contact_phone"
    t.string "new_order_notifications_email"
    t.bigint "checkout_zone_id"
    t.string "seo_robots"
    t.string "supported_locales"
    t.datetime "deleted_at", precision: nil
    t.jsonb "settings"
    t.jsonb "metadata"
    t.text "storefront_custom_code_head"
    t.text "storefront_custom_code_body_start"
    t.text "storefront_custom_code_body_end"
    t.string "default_country_code"
    t.string "setup_token"
    t.jsonb "preferences"
    t.index ["code"], name: "index_spree_stores_on_code", unique: true
    t.index ["default"], name: "index_spree_stores_on_default"
    t.index ["deleted_at"], name: "index_spree_stores_on_deleted_at"
    t.index ["setup_token"], name: "index_spree_stores_on_setup_token", unique: true
    t.index ["url"], name: "index_spree_stores_on_url"
  end

  create_table "spree_stripe_payment_intents", force: :cascade do |t|
    t.decimal "amount", precision: 10, scale: 2, default: "0.0", null: false
    t.bigint "order_id", null: false
    t.bigint "payment_method_id", null: false
    t.string "stripe_id", null: false
    t.string "client_secret", null: false
    t.string "customer_id"
    t.string "ephemeral_key_secret"
    t.string "stripe_payment_method_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id", "stripe_id"], name: "index_spree_stripe_payment_intents_on_order_id_and_stripe_id", unique: true
    t.index ["order_id"], name: "index_spree_stripe_payment_intents_on_order_id"
    t.index ["payment_method_id"], name: "index_spree_stripe_payment_intents_on_payment_method_id"
  end

  create_table "spree_stripe_payment_methods_webhook_keys", force: :cascade do |t|
    t.bigint "payment_method_id", null: false
    t.bigint "webhook_key_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["payment_method_id", "webhook_key_id"], name: "index_payment_method_id_webhook_key_id_uniqueness", unique: true
    t.index ["payment_method_id"], name: "index_payment_methods_webhook_keys_on_payment_method_id"
    t.index ["webhook_key_id"], name: "index_payment_methods_webhook_keys_on_webhook_key_id"
  end

  create_table "spree_stripe_webhook_keys", force: :cascade do |t|
    t.string "stripe_id", null: false
    t.string "signing_secret", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["signing_secret"], name: "index_spree_stripe_webhook_keys_on_signing_secret", unique: true
    t.index ["stripe_id"], name: "index_spree_stripe_webhook_keys_on_stripe_id", unique: true
  end

  create_table "spree_suppliers", force: :cascade do |t|
    t.string "name", null: false
    t.string "contact_name"
    t.string "email"
    t.string "phone"
    t.text "notes"
    t.bigint "store_id", null: false
    t.integer "purchase_orders_count", default: 0, null: false
    t.string "address1"
    t.string "address2"
    t.string "city"
    t.string "state_name"
    t.string "state_code"
    t.string "country_code"
    t.string "postal_code"
    t.jsonb "metadata"
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["deleted_at"], name: "index_spree_suppliers_on_deleted_at"
    t.index ["store_id", "name"], name: "index_spree_suppliers_on_store_id_and_name", unique: true
    t.index ["store_id"], name: "index_spree_suppliers_on_store_id"
  end

  create_table "spree_taggings", force: :cascade do |t|
    t.bigint "tag_id"
    t.string "taggable_type"
    t.bigint "taggable_id"
    t.string "tagger_type"
    t.bigint "tagger_id"
    t.string "context", limit: 128
    t.datetime "created_at", precision: nil
    t.string "tenant", limit: 128
    t.index ["context"], name: "index_spree_taggings_on_context"
    t.index ["tag_id", "taggable_id", "taggable_type", "context", "tagger_id", "tagger_type"], name: "spree_taggings_idx", unique: true
    t.index ["tag_id"], name: "index_spree_taggings_on_tag_id"
    t.index ["taggable_id", "taggable_type", "context"], name: "spree_taggings_taggable_context_idx"
    t.index ["taggable_id", "taggable_type", "tagger_id", "context"], name: "spree_taggings_idy"
    t.index ["taggable_id"], name: "index_spree_taggings_on_taggable_id"
    t.index ["taggable_type", "taggable_id"], name: "index_spree_taggings_on_taggable_type_and_taggable_id"
    t.index ["taggable_type"], name: "index_spree_taggings_on_taggable_type"
    t.index ["tagger_id", "tagger_type"], name: "index_spree_taggings_on_tagger_id_and_tagger_type"
    t.index ["tagger_id"], name: "index_spree_taggings_on_tagger_id"
    t.index ["tagger_type", "tagger_id"], name: "index_spree_taggings_on_tagger_type_and_tagger_id"
    t.index ["tenant"], name: "index_spree_taggings_on_tenant"
  end

  create_table "spree_tags", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "taggings_count", default: 0
    t.index "lower((name)::text) varchar_pattern_ops", name: "index_spree_tags_on_lower_name"
    t.index ["name"], name: "index_spree_tags_on_name", unique: true
  end

  create_table "spree_tax_categories", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.boolean "is_default", default: false
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "tax_code"
    t.bigint "store_id"
    t.index ["deleted_at"], name: "index_spree_tax_categories_on_deleted_at"
    t.index ["is_default"], name: "index_spree_tax_categories_on_is_default"
    t.index ["store_id", "name"], name: "index_spree_tax_categories_on_store_id_and_name", unique: true, where: "(deleted_at IS NULL)"
    t.index ["store_id"], name: "index_spree_tax_categories_on_store_id"
  end

  create_table "spree_tax_exemption_certificates", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.string "country_code"
    t.string "state_code"
    t.string "certificate_number", null: false
    t.string "reason_code"
    t.string "status", null: false
    t.datetime "issued_at"
    t.datetime "expires_at"
    t.string "issuing_authority"
    t.datetime "verified_at"
    t.bigint "verified_by_id"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "tax_exemption_reason_id"
    t.index ["company_id", "status"], name: "idx_on_company_id_status_9f9c6d73b6"
    t.index ["company_id"], name: "index_spree_tax_exemption_certificates_on_company_id"
    t.index ["country_code", "state_code"], name: "idx_on_country_code_state_code_21132110e7"
    t.index ["tax_exemption_reason_id"], name: "idx_on_tax_exemption_reason_id_5c3e42a6be"
    t.index ["verified_by_id"], name: "index_spree_tax_exemption_certificates_on_verified_by_id"
  end

  create_table "spree_tax_exemption_reasons", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "name", null: false
    t.string "code", null: false
    t.boolean "active", default: true, null: false
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["store_id", "code"], name: "idx_tax_exemption_reasons_on_store_and_code", unique: true
    t.index ["store_id", "name"], name: "idx_tax_exemption_reasons_on_store_and_name", unique: true
  end

  create_table "spree_tax_identifiers", force: :cascade do |t|
    t.string "owner_type", null: false
    t.bigint "owner_id", null: false
    t.string "kind", null: false
    t.string "value", null: false
    t.string "validation_status"
    t.datetime "validated_at"
    t.jsonb "validation_evidence"
    t.string "source"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["owner_type", "owner_id", "kind", "value"], name: "index_spree_tax_identifiers_on_owner_kind_and_value", unique: true
    t.index ["owner_type", "owner_id", "kind"], name: "index_spree_tax_identifiers_on_owner_and_kind", unique: true, where: "((owner_type)::text <> 'Spree::BusinessEntity'::text)"
    t.index ["owner_type", "owner_id"], name: "index_spree_tax_identifiers_on_owner"
  end

  create_table "spree_tax_lines", force: :cascade do |t|
    t.bigint "cart_id"
    t.bigint "order_id"
    t.bigint "tax_rate_id"
    t.bigint "line_item_id"
    t.bigint "fulfillment_id"
    t.bigint "fee_id"
    t.decimal "amount", precision: 19, scale: 4, null: false
    t.decimal "rate", precision: 8, scale: 5, null: false
    t.string "label", null: false
    t.boolean "included", null: false
    t.string "provider_id"
    t.jsonb "data"
    t.jsonb "metadata"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "taxability_reason"
    t.string "country_code"
    t.string "state_code"
    t.bigint "return_line_item_id"
    t.bigint "claim_line_item_id"
    t.bigint "exchange_line_item_id"
    t.bigint "original_tax_line_id"
    t.boolean "credit", default: false, null: false
    t.index ["cart_id"], name: "index_spree_tax_lines_on_cart_id"
    t.index ["claim_line_item_id"], name: "index_spree_tax_lines_on_claim_line_item_id"
    t.index ["country_code", "state_code"], name: "index_spree_tax_lines_on_country_code_and_state_code"
    t.index ["exchange_line_item_id"], name: "index_spree_tax_lines_on_exchange_line_item_id"
    t.index ["fee_id"], name: "index_spree_tax_lines_on_fee_id"
    t.index ["fulfillment_id"], name: "index_spree_tax_lines_on_fulfillment_id"
    t.index ["line_item_id"], name: "index_spree_tax_lines_on_line_item_id"
    t.index ["order_id"], name: "index_spree_tax_lines_on_order_id"
    t.index ["original_tax_line_id"], name: "index_spree_tax_lines_on_original_tax_line_id"
    t.index ["return_line_item_id"], name: "index_spree_tax_lines_on_return_line_item_id"
    t.index ["tax_rate_id"], name: "index_spree_tax_lines_on_tax_rate_id"
    t.index ["taxability_reason"], name: "index_spree_tax_lines_on_taxability_reason"
  end

  create_table "spree_tax_rates", force: :cascade do |t|
    t.decimal "amount", precision: 8, scale: 5
    t.bigint "zone_id"
    t.bigint "tax_category_id"
    t.boolean "included_in_price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.boolean "show_rate_in_label", default: true
    t.datetime "deleted_at", precision: nil
    t.jsonb "metadata"
    t.bigint "store_id"
    t.string "country_code"
    t.string "state_code"
    t.index ["country_code", "state_code"], name: "index_spree_tax_rates_on_country_code_and_state_code"
    t.index ["deleted_at"], name: "index_spree_tax_rates_on_deleted_at"
    t.index ["included_in_price"], name: "index_spree_tax_rates_on_included_in_price"
    t.index ["show_rate_in_label"], name: "index_spree_tax_rates_on_show_rate_in_label"
    t.index ["store_id"], name: "index_spree_tax_rates_on_store_id"
    t.index ["tax_category_id"], name: "index_spree_tax_rates_on_tax_category_id"
    t.index ["zone_id"], name: "index_spree_tax_rates_on_zone_id"
  end

  create_table "spree_taxon_rules", force: :cascade do |t|
    t.bigint "taxon_id", null: false
    t.string "type", null: false
    t.string "value", null: false
    t.string "match_policy", default: "is_equal_to", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["taxon_id"], name: "index_spree_taxon_rules_on_taxon_id"
  end

  create_table "spree_taxonomies", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position", default: 0
    t.bigint "store_id"
    t.jsonb "metadata"
    t.index ["name", "store_id"], name: "index_spree_taxonomies_on_name_and_store_id", unique: true
    t.index ["position"], name: "index_spree_taxonomies_on_position"
    t.index ["store_id"], name: "index_spree_taxonomies_on_store_id"
  end

  create_table "spree_taxonomy_translations", force: :cascade do |t|
    t.string "name"
    t.string "locale", null: false
    t.bigint "spree_taxonomy_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["locale"], name: "index_spree_taxonomy_translations_on_locale"
    t.index ["spree_taxonomy_id", "locale"], name: "index_spree_taxonomy_translations_on_spree_taxonomy_id_locale", unique: true
  end

  create_table "spree_trackers", force: :cascade do |t|
    t.string "analytics_id"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "engine", default: 0, null: false
    t.index ["active"], name: "index_spree_trackers_on_active"
  end

  create_table "spree_upgrade_records", force: :cascade do |t|
    t.string "version", null: false
    t.string "source", null: false
    t.datetime "completed_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["version"], name: "index_spree_upgrade_records_on_version", unique: true
  end

  create_table "spree_user_identities", force: :cascade do |t|
    t.string "user_type", null: false
    t.bigint "user_id", null: false
    t.string "provider", null: false
    t.string "uid", null: false
    t.jsonb "info"
    t.text "access_token"
    t.text "refresh_token"
    t.datetime "expires_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["provider", "uid", "user_type"], name: "index_spree_user_identities_on_provider_uid_user_type", unique: true
    t.index ["user_type", "user_id"], name: "index_spree_user_identities_on_user"
  end

  create_table "spree_users", force: :cascade do |t|
    t.string "encrypted_password", limit: 128
    t.string "password_salt", limit: 128
    t.string "email"
    t.string "remember_token"
    t.string "persistence_token"
    t.string "reset_password_token"
    t.string "perishable_token"
    t.integer "sign_in_count", default: 0, null: false
    t.integer "failed_attempts", default: 0, null: false
    t.datetime "last_request_at", precision: nil
    t.datetime "current_sign_in_at", precision: nil
    t.datetime "last_sign_in_at", precision: nil
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.string "login"
    t.bigint "ship_address_id"
    t.bigint "bill_address_id"
    t.string "authentication_token"
    t.string "unlock_token"
    t.datetime "locked_at", precision: nil
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.jsonb "metadata"
  end

  create_table "spree_variant_media", force: :cascade do |t|
    t.bigint "variant_id", null: false
    t.bigint "media_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["media_id"], name: "idx_variant_media_media"
    t.index ["variant_id", "media_id"], name: "idx_variant_media_unique", unique: true
  end

  create_table "spree_variants", force: :cascade do |t|
    t.string "sku", default: "", null: false
    t.decimal "weight", precision: 8, scale: 2, default: "0.0"
    t.decimal "height", precision: 8, scale: 2
    t.decimal "width", precision: 8, scale: 2
    t.decimal "depth", precision: 8, scale: 2
    t.datetime "deleted_at", precision: nil
    t.boolean "is_master", default: false
    t.bigint "product_id"
    t.decimal "cost_price", precision: 19, scale: 4
    t.integer "position"
    t.string "cost_currency"
    t.boolean "track_inventory", default: true
    t.bigint "tax_category_id"
    t.datetime "updated_at", precision: nil, null: false
    t.datetime "discontinue_on", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.jsonb "metadata"
    t.string "barcode"
    t.string "weight_unit"
    t.string "dimensions_unit"
    t.integer "media_count", default: 0, null: false
    t.bigint "primary_media_id"
    t.boolean "preorderable"
    t.datetime "preorder_ships_at"
    t.integer "backorder_limit"
    t.string "hs_code"
    t.string "country_of_origin"
    t.string "customs_description"
    t.bigint "seller_id"
    t.bigint "delivery_profile_id"
    t.integer "minimum_order_quantity"
    t.integer "order_multiple"
    t.string "purchase_unit"
    t.integer "units_per_carton"
    t.bigint "carton_package_type_id"
    t.decimal "carton_weight", precision: 8, scale: 2
    t.integer "cartons_per_pallet"
    t.index ["barcode"], name: "index_spree_variants_on_barcode"
    t.index ["carton_package_type_id"], name: "index_spree_variants_on_carton_package_type_id"
    t.index ["deleted_at"], name: "index_spree_variants_on_deleted_at"
    t.index ["delivery_profile_id"], name: "index_spree_variants_on_delivery_profile_id"
    t.index ["discontinue_on"], name: "index_spree_variants_on_discontinue_on"
    t.index ["is_master"], name: "index_spree_variants_on_is_master"
    t.index ["media_count"], name: "index_spree_variants_on_media_count"
    t.index ["position"], name: "index_spree_variants_on_position"
    t.index ["primary_media_id"], name: "index_spree_variants_on_primary_media_id"
    t.index ["product_id"], name: "index_spree_variants_on_product_id"
    t.index ["seller_id"], name: "index_spree_variants_on_seller_id"
    t.index ["sku"], name: "index_spree_variants_on_sku"
    t.index ["tax_category_id"], name: "index_spree_variants_on_tax_category_id"
    t.index ["track_inventory"], name: "index_spree_variants_on_track_inventory"
  end

  create_table "spree_webhook_deliveries", force: :cascade do |t|
    t.bigint "webhook_endpoint_id", null: false
    t.string "event_name", null: false
    t.jsonb "payload", null: false
    t.integer "response_code"
    t.text "response_body"
    t.string "error_type"
    t.integer "execution_time"
    t.text "request_errors"
    t.boolean "success"
    t.datetime "delivered_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "event_id"
    t.index ["delivered_at"], name: "index_spree_webhook_deliveries_on_delivered_at"
    t.index ["event_name"], name: "index_spree_webhook_deliveries_on_event_name"
    t.index ["response_code"], name: "index_spree_webhook_deliveries_on_response_code"
    t.index ["success"], name: "index_spree_webhook_deliveries_on_success"
    t.index ["webhook_endpoint_id", "event_id"], name: "index_spree_webhook_deliveries_on_endpoint_and_event", unique: true, where: "(event_id IS NOT NULL)"
    t.index ["webhook_endpoint_id"], name: "index_spree_webhook_deliveries_on_webhook_endpoint_id"
  end

  create_table "spree_webhook_endpoints", force: :cascade do |t|
    t.bigint "store_id", null: false
    t.string "url", null: false
    t.boolean "active", default: true, null: false
    t.jsonb "subscriptions", null: false
    t.string "secret_key", null: false
    t.datetime "deleted_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.string "disabled_reason"
    t.datetime "disabled_at"
    t.index ["active"], name: "index_spree_webhook_endpoints_on_active"
    t.index ["deleted_at"], name: "index_spree_webhook_endpoints_on_deleted_at"
    t.index ["store_id"], name: "index_spree_webhook_endpoints_on_store_id"
  end

  create_table "spree_wishlist_items", force: :cascade do |t|
    t.bigint "variant_id"
    t.bigint "wishlist_id"
    t.integer "quantity", default: 1, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["variant_id", "wishlist_id"], name: "index_spree_wishlist_items_on_variant_id_and_wishlist_id", unique: true
    t.index ["variant_id"], name: "index_spree_wishlist_items_on_variant_id"
    t.index ["wishlist_id"], name: "index_spree_wishlist_items_on_wishlist_id"
  end

  create_table "spree_wishlists", force: :cascade do |t|
    t.bigint "customer_id"
    t.bigint "store_id"
    t.string "name"
    t.string "token", null: false
    t.boolean "is_private", default: true, null: false
    t.boolean "is_default", default: false, null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["customer_id", "is_default"], name: "index_spree_wishlists_on_customer_id_and_is_default"
    t.index ["customer_id"], name: "index_spree_wishlists_on_customer_id"
    t.index ["store_id"], name: "index_spree_wishlists_on_store_id"
    t.index ["token"], name: "index_spree_wishlists_on_token", unique: true
  end

  create_table "spree_zone_members", force: :cascade do |t|
    t.string "zoneable_type"
    t.bigint "zoneable_id"
    t.bigint "zone_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["zone_id", "zoneable_type", "zoneable_id"], name: "index_spree_zone_members_uniqueness", unique: true
    t.index ["zone_id"], name: "index_spree_zone_members_on_zone_id"
  end

  create_table "spree_zones", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.boolean "default_tax", default: false
    t.integer "zone_members_count", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "kind", default: "state"
    t.index ["default_tax"], name: "index_spree_zones_on_default_tax"
    t.index ["kind"], name: "index_spree_zones_on_kind"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "solid_queue_batch_executions", "solid_queue_batches", column: "batch_id", on_delete: :cascade
  add_foreign_key "solid_queue_batch_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_blocked_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_claimed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_failed_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_ready_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_recurring_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "solid_queue_scheduled_executions", "solid_queue_jobs", column: "job_id", on_delete: :cascade
  add_foreign_key "spree_category_translations", "spree_categories"
  add_foreign_key "spree_option_type_translations", "spree_option_types"
  add_foreign_key "spree_option_value_translations", "spree_option_values"
  add_foreign_key "spree_payment_sources", "spree_payment_methods", column: "payment_method_id"
  add_foreign_key "spree_product_translations", "spree_products"
  add_foreign_key "spree_store_translations", "spree_stores"
  add_foreign_key "spree_taxonomy_translations", "spree_taxonomies"
end
