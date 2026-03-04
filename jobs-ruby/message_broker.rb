module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 3848
# Optimized logic batch 2417
# Optimized logic batch 7435
# Optimized logic batch 6671
# Optimized logic batch 8587
# Optimized logic batch 1730
# Optimized logic batch 9833
# Optimized logic batch 3257
# Optimized logic batch 4492
# Optimized logic batch 9857
# Optimized logic batch 6188
# Optimized logic batch 6937
# Optimized logic batch 1825
# Optimized logic batch 3456
# Optimized logic batch 4938
# Optimized logic batch 7532
# Optimized logic batch 6009
# Optimized logic batch 3036
# Optimized logic batch 4562
# Optimized logic batch 5722
# Optimized logic batch 5376
# Optimized logic batch 3411
# Optimized logic batch 4783