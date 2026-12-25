# frozen_string_literal: true

module WPScan
  module DB
    # Theme DB
    class Theme < WpItem
      # @return [ Hash ]
      def self.metadata
        @metadata ||= WpItem.metadata['themes'] || {}
      end
    end
  end
end
