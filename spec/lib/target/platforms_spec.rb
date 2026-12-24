# frozen_string_literal: true

describe WPScan::Target do
  subject(:target) { described_class.new(url).extend(described_class::Platform::PHP) }

  let(:url)      { 'http://e.org' }
  let(:fixtures) { FIXTURES.join('target', 'platform', 'php') }

  before { allow(target).to receive(:sub_dir).and_return(false) }

  it_behaves_like described_class::Platform::PHP
end
