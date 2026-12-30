# frozen_string_literal: true

module WPScan
  module DB
    # WP Version
    class Version < WpItem
      # @return [ Hash ]
      def self.metadata
        @metadata ||= WpItem.metadata['wordpress'] || {}
      end
    end
  end
end
