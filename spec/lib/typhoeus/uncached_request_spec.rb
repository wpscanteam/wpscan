# frozen_string_literal: true

describe WPScan::UncachedRequest do
  let(:response) { Typhoeus::Response.new(code: 200, body: 'cached') }
  let(:cache)    { instance_double(WPScan::Cache::Typhoeus, get: response) }

  def cached_response(**params)
    Typhoeus::Request.new('http://e.org/', cache: cache, **params).cached_response
  end

  it 'uses the cache when the cache_ttl is positive or not set' do
    expect(cached_response(cache_ttl: 600)).to eql response
    expect(cached_response).to eql response
  end

  it 'does not use the cache when the cache_ttl is 0' do
    expect(cached_response(cache_ttl: 0)).to be_nil
  end
end
