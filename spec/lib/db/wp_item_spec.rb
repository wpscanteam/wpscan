# frozen_string_literal: true

describe WPScan::DB::WpItem do
  describe '#vulnerabilities' do
    # Handled in spec/app/models/plugin_spec
  end

  describe '.metadata' do
    let(:subclasses) { [WPScan::DB::Plugin, WPScan::DB::Theme, WPScan::DB::Version] }

    before do
      [described_class, *subclasses].each { |klass| klass.instance_variable_set(:@metadata, nil) }
    end

    it 'parses the file once for all the subclasses' do
      allow(File).to receive(:read).and_call_original
      expect(File).to receive(:read).with(described_class.metadata_file).once.and_call_original

      expect(subclasses.map(&:metadata)).to all(be_a(Hash).and(satisfy(&:any?)))
    end
  end
end
