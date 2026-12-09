require 'main_spec_helper'
require 'receive_emails/IMAP_connector'

RSpec.describe ReceiveEmails::IMAPConnector do
  let(:config) do
    { host: 'imap.example.com', port: 993, ssl: true, login: 'user', password: 'secret' }
  end
  let(:imap) do
    instance_double(Net::IMAP, login: true, logout: true, disconnect: true)
  end

  before do
    allow(Net::IMAP).to receive(:new).and_return(imap)
  end

  describe '.with_connection' do
    it 'closes the connection after the block' do
      described_class.with_connection(config) { |connector| connector }

      expect(imap).to have_received(:logout)
      expect(imap).to have_received(:disconnect)
    end

    it 'closes the connection and re-raises when the block raises' do
      expect do
        described_class.with_connection(config) { raise 'processing failed' }
      end.to raise_error('processing failed')

      expect(imap).to have_received(:logout)
      expect(imap).to have_received(:disconnect)
    end
  end

  describe '.new' do
    it 'closes the socket when login fails' do
      allow(imap).to receive(:login).and_raise(StandardError, 'login failed')

      expect { described_class.new(config) }.to raise_error(StandardError, 'login failed')

      expect(imap).to have_received(:disconnect)
    end

    it 'raises when no config is supplied' do
      expect { described_class.new(nil) }.to raise_error('No config supplied for IMAP connection')
    end
  end
end
