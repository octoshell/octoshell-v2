require 'main_spec_helper'

RSpec.describe ReceiveEmails::FetchInboxWorker do
  describe '#perform' do
    it 'fetches the inbox through the IMAP connector' do
      connector = instance_double(ReceiveEmails::IMAPConnector, call: true)
      allow(ReceiveEmails::IMAPConnector).to receive(:new).and_return(connector)

      described_class.new.perform

      expect(connector).to have_received(:call)
    end
  end
end
