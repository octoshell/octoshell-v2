module Core
  class LogNodeStatesWorker
    include Sidekiq::Worker
    sidekiq_options queue: :job, retry: false

    def perform(*cluster_ids)
      Core::Cluster.where(id: cluster_ids).find_each(&:log_node_states)
    end
  end
end
