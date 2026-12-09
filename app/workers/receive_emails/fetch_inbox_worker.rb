module ReceiveEmails
  class FetchInboxWorker
    include Sidekiq::Worker
    sidekiq_options queue: :low, retry: false

    def perform
      ReceiveEmails::IMAPConnector.with_connection(&:call)
    end
  end
end
