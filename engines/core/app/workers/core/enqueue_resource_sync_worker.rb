module Core
  class EnqueueResourceSyncWorker
    include Sidekiq::Worker
    sidekiq_options queue: :default

    def perform
      Core::ResourceControl.find_each(&:enqueue_synchronize)
    end
  end
end
