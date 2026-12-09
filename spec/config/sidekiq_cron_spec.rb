require 'main_spec_helper'

RSpec.describe 'sidekiq cron schedule' do
  let(:schedule) { YAML.load_file(Rails.root.join('config/sidekiq_cron.yml')) }

  it 'defines all periodic jobs' do
    expect(schedule.keys).to contain_exactly(
      'pack_expired',
      'delete_pending_users',
      'fetch_inbox',
      'log_node_states',
      'calculate_resources',
      'enqueue_resource_sync',
      'resource_usage_emails'
    )
  end

  it 'has a valid class and cron expression for every job' do
    schedule.each do |name, attributes|
      expect(attributes).to include('class', 'cron'), "#{name} is missing class or cron"
      expect(attributes['class'].constantize).to respond_to(:perform_async),
                                                 "#{name} class is not a Sidekiq worker"
      expect(Fugit.parse_cron(attributes['cron'])).not_to be_nil, "#{name} has an invalid cron"
    end
  end

  it 'routes the heavy jobs to the expected queues' do
    expect(schedule['log_node_states']['queue']).to eq('job')
    expect(schedule['fetch_inbox']['queue']).to eq('low')
  end

  it 'takes the node-state clusters from the schedule config' do
    expect(schedule['log_node_states']['args']).to eq([5, 8])
  end
end
