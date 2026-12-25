# frozen_string_literal: true

describe WPScan::DB::DynamicFinders::Base do
  subject(:dynamic_finders) { described_class }

  # Handled in spec/lib/db/dynamic_finders/plugin and wordpress

  describe '.all_df_data' do
    let(:subclasses) do
      [WPScan::DB::DynamicFinders::Plugin, WPScan::DB::DynamicFinders::Theme, WPScan::DB::DynamicFinders::Wordpress]
    end

    before do
      [described_class, *subclasses].each do |klass|
        klass.instance_variable_set(:@all_df_data, nil)
        klass.instance_variable_set(:@df_data, nil)
      end
    end

    it 'parses the file once for all the subclasses' do
      expect(YAML).to receive(:safe_load_file).with(described_class.df_file, any_args).once.and_call_original

      expect(subclasses.map(&:df_data)).to all(be_a(Hash).and(satisfy(&:any?)))
    end
  end
end
