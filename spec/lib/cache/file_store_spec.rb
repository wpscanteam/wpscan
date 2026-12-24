# frozen_string_literal: true

describe WPScan::Cache::FileStore do
  subject(:cache) { described_class.new(storage_path, serializer) }

  let(:storage_path) { Dir.mktmpdir }
  let(:serializer)   { Marshal }
  let(:key)          { 'key' }

  after { FileUtils.rm_rf(storage_path) }

  describe '#new' do
    subject(:cache) { described_class.new(storage_path) }

    its(:serializer)   { should be Marshal }
    its(:storage_path) { should eql storage_path }
  end

  describe '#clean' do
    it 'removes all files from the storage path' do
      cache.write_entry('key1', 'data', 60)
      cache.write_entry('key2', 'data', 60)

      expect { cache.clean }.to change { Dir.children(storage_path).size }.from(4).to(0)
    end
  end

  describe '#read_entry' do
    context 'when the entry does not exist' do
      it 'returns nil' do
        expect(cache.read_entry(key)).to be_nil
      end
    end

    context 'when the file is empty (marshal data too short error)' do
      it 'returns nil' do
        cache.write_entry(key, 'data', 60)
        File.write(cache.entry_path(key), '')

        expect(cache.read_entry(key)).to be_nil
      end
    end

    context 'when the entry has expired' do
      it 'returns nil' do
        cache.write_entry(key, 'data', 60)
        File.write(cache.entry_expiration_path(key), Time.now.to_i - 200)

        expect(cache.read_entry(key)).to be_nil
      end
    end
  end

  describe '#write_entry' do
    context 'when the data can be dumped' do
      it 'stores it' do
        cache.write_entry(key, 'data', 60)

        expect(cache.read_entry(key)).to eql 'data'
      end
    end

    [0, nil].each do |cache_ttl|
      context "when the cache_ttl is #{cache_ttl.inspect}" do
        it 'does not store anything' do
          cache.write_entry(key, 'data', cache_ttl)

          expect(Dir.children(storage_path)).to be_empty
        end
      end
    end

    context 'when the data is too big to dump' do
      # Stubbed: reproducing it takes a String of 2GiB or more
      before { allow(serializer).to receive(:dump).and_raise(TypeError, 'long too big to dump') }

      it 'does not raise nor store anything' do
        expect { cache.write_entry(key, 'data', 60) }.not_to raise_error

        expect(Dir.children(storage_path)).to be_empty
      end
    end

    context 'when the data cannot be dumped for another reason' do
      it 'raises' do
        expect { cache.write_entry(key, proc {}, 60) }.to raise_error(TypeError, /no _dump_data/)
      end
    end
  end
end
