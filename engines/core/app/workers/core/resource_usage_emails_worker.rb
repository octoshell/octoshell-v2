module Core
  class ResourceUsageEmailsWorker
    include Sidekiq::Worker
    sidekiq_options queue: :default

    def perform
      Core::ResourceControl.send_resource_usage_emails
    end
  end
end
