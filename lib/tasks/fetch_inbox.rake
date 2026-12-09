task fetch_inbox: :environment do
  ReceiveEmails::IMAPConnector.with_connection(&:call)
end
