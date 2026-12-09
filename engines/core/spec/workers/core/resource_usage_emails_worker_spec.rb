require 'main_spec_helper'

RSpec.describe Core::ResourceUsageEmailsWorker do
  describe '#perform' do
    it 'sends resource usage emails' do
      expect(Core::ResourceControl).to receive(:send_resource_usage_emails)

      described_class.new.perform
    end
  end
end
