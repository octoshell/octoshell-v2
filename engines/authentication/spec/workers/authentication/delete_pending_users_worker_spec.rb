require 'main_spec_helper'

RSpec.describe Authentication::DeletePendingUsersWorker do
  describe '#perform' do
    it 'deletes pending users' do
      expect(User).to receive(:delete_pending_users)

      described_class.new.perform
    end
  end
end
