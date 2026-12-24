# frozen_string_literal: true

module WPScan
  # Makes sure that a request with a cache_ttl of 0 is always sent.
  #
  # Typhoeus >= 1.7 leaves cache_ttl out of the cache key, so such a request would otherwise get the
  # response cached by an identical one with a higher cache_ttl.
  module UncachedRequest
    def cached_response
      super unless cache_ttl&.zero?
    end
  end
end

Typhoeus::Request.prepend(WPScan::UncachedRequest)
