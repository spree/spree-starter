require 'rails_helper'

# The test environment never delivers over SMTP, so load the other environment
# files against a stand-in application and read the settings they produce.
RSpec.describe 'SMTP settings' do
  def smtp_settings(environment, env)
    file = Rails.root.join('config/environments', "#{environment}.rb")
    action_mailer = ActiveSupport::OrderedOptions.new
    application = double(config: double(action_mailer: action_mailer).as_null_object).as_null_object
    allow(application).to receive(:configure) { |&block| application.instance_eval(&block) }
    allow(Rails).to receive(:application).and_return(application)
    stub_const('ENV', { 'SMTP_HOST' => 'smtp.example.com' }.merge(env))

    load file
    action_mailer.smtp_settings
  end

  %w[production development].each do |environment|
    context "in #{environment}" do
      %w[465 2465].each do |port|
        it "opens a TLS connection on port #{port}" do
          expect(smtp_settings(environment, 'SMTP_PORT' => port)).
            to include(port: port.to_i, tls: true, enable_starttls_auto: false)
        end
      end

      %w[25 587].each do |port|
        it "uses STARTTLS on port #{port}" do
          expect(smtp_settings(environment, 'SMTP_PORT' => port)).
            to include(port: port.to_i, tls: false, enable_starttls_auto: true)
        end
      end

      it 'uses STARTTLS when no port is set' do
        expect(smtp_settings(environment, {})).to include(tls: false, enable_starttls_auto: true)
      end
    end
  end
end
