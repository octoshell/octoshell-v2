require 'main_spec_helper'

RSpec.describe Core::EnqueueResourceSyncWorker do
  describe '#perform' do
    before do
      create(:resource_control)
    end

    it 'enqueues synchronization for every resource control' do
      enqueued_ids = []
      allow_any_instance_of(Core::ResourceControl).to receive(:enqueue_synchronize) do |resource_control|
        enqueued_ids << resource_control.id
      end

      described_class.new.perform

      expect(enqueued_ids).to match_array(Core::ResourceControl.pluck(:id))
    end
  end
end
