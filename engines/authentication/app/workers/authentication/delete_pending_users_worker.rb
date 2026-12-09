module Authentication
  class DeletePendingUsersWorker
    include Sidekiq::Worker
    sidekiq_options queue: :default

    def perform
      User.delete_pending_users
    end
  end
end
