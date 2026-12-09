module ReceiveEmails
  class FetchInboxWorker
    include Sidekiq::Worker
    sidekiq_options queue: :low, retry: false

    def perform
      ReceiveEmails::IMAPConnector.new.call
    end
  end
end
