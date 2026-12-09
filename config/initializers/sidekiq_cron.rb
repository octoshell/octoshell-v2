Sidekiq::Cron.configure do |config|
  config.cron_schedule_file = Rails.root.join('config/sidekiq_cron.yml').to_s
  config.cron_poll_interval = 30
  config.reschedule_grace_period = 600
end
