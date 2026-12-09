require 'main_spec_helper'

RSpec.describe ReceiveEmails::FetchInboxWorker do
  describe '#perform' do
    let(:connector) { instance_double(ReceiveEmails::IMAPConnector, call: true, close: true) }

    before do
      allow(ReceiveEmails::IMAPConnector).to receive(:new).and_return(connector)
    end

    it 'fetches the inbox through the IMAP connector' do
      described_class.new.perform

      expect(connector).to have_received(:call)
    end

    it 'closes the connection after fetching' do
      described_class.new.perform

      expect(connector).to have_received(:close)
    end

    it 'closes the connection when fetching raises' do
      allow(connector).to receive(:call).and_raise('fetch failed')

      expect { described_class.new.perform }.to raise_error('fetch failed')
      expect(connector).to have_received(:close)
    end
  end
end
