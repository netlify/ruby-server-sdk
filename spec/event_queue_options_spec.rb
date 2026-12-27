require 'spec_helper'
require 'logger'

describe DevCycle::EventQueueOptions do
  it 'serializes without the logger' do
    options = described_class.new(1000, false, true, 2000, 500, 'https://events.devcycle.com', 100, Logger.new($stdout))

    expect(Oj.load(Oj.dump(options.to_hash, mode: :json))).to eq(
      'event_flush_interval_ms' => 1000,
      'disable_automatic_event_logging' => false,
      'disable_custom_event_logging' => true,
      'max_event_queue_size' => 2000,
      'flush_event_queue_size' => 500,
      'events_api_uri' => 'https://events.devcycle.com',
      'event_request_chunk_size' => 100
    )
  end
end
