# frozen_string_literal: true

module WPScan
  module DB
    # WpItem - super DB class for Plugin, Theme and Version
    class WpItem
      # @param [ String ] identifier The plugin/theme slug or version number
      #
      # @return [ Hash ] The JSON data from the metadata associated to the identifier
      def self.metadata_at(identifier)
        metadata[identifier] || {}
      end

      # Subclasses must call this on WpItem rather than via super: @metadata is per class, so super
      # would parse and keep the whole file once per subclass.
      #
      # @return [ JSON ]
      def self.metadata
        @metadata ||= read_json_file(metadata_file)
      end

      # @return [ Pathname ]
      def self.metadata_file
        @metadata_file ||= DB_DIR.join('metadata.json')
      end
    end
  end
end
