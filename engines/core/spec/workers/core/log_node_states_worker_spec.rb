require 'main_spec_helper'

RSpec.describe Core::LogNodeStatesWorker do
  describe '#perform' do
    before do
      create(:cluster, id: 5)
      create(:cluster, id: 8)
      create(:cluster, id: 9)
    end

    it 'logs node states for the clusters passed as arguments' do
      expect(Core::Cluster).to receive(:where).with(id: [5, 8]).and_call_original
      logged_ids = []
      allow_any_instance_of(Core::Cluster).to receive(:log_node_states) do |cluster|
        logged_ids << cluster.id
      end

      described_class.new.perform(5, 8)

      expect(logged_ids).to contain_exactly(5, 8)
    end
  end
end
