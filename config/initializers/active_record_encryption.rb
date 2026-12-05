# frozen_string_literal: true

# Warn (don't crash) when a production app boots without Active Record
# encryption keys: Spree then stores webhook signing keys, gateway customer ids
# and OAuth tokens in plain text. See config/application.rb and .env.example.
# Skipped during `assets:precompile`, which runs without runtime secrets.
if Rails.env.production? && ENV["SECRET_KEY_BASE_DUMMY"].blank?
  missing = %i[primary_key deterministic_key key_derivation_salt].reject do |key|
    Rails.configuration.active_record.encryption[key].present?
  end

  # An example value copied from a docs page encrypts nothing: anyone can
  # decrypt with it. Only a warning, because refusing to boot would lock a
  # store out of the data it already encrypted with that key. A setting may
  # hold several values while a key is being rotated.
  examples = %i[primary_key deterministic_key key_derivation_salt].select do |key|
    Array(Rails.configuration.active_record.encryption[key]).any? do |value|
      value.to_s.match?(/\A(change[-_ ]?me|replace[-_ ]?me|\.+\z)/i)
    end
  end

  if examples.any?
    readable = (examples - [ :key_derivation_salt ]).any?
    Rails.logger.warn(
      "[Spree] Active Record encryption uses an example value (#{examples.join(', ')}). " \
      "#{'Anyone who knows that value can decrypt the secrets Spree stores. ' if readable}" \
      "Replacing it makes data encrypted with it unreadable, so plan the change: " \
      "https://spreecommerce.org/docs/developer/deployment/environment_variables#active-record-encryption"
    )
  end

  if missing.any?
    Rails.logger.warn(
      "[Spree] Active Record encryption is not fully configured (missing: #{missing.join(', ')}). " \
      "Secrets such as webhook signing keys and OAuth tokens will be stored in plain text. " \
      "Generate keys with `bin/rails db:encryption:init` and set " \
      "#{missing.map { |key| "ACTIVE_RECORD_ENCRYPTION_#{key.upcase}" }.join(', ')}."
    )
  end
end
