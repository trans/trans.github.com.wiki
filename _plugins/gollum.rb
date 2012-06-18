module Jekyll
  module Convertible

    # Callback for plugins to preprocess content prior to templating.
    def preprocess(content)
      process_wikiwords(content)
    end

    # support for WikiWords (basically)
    def process_wikiwords(full_document)
      full_document.gsub(/\[\[([A-Za-z0-9_\-\ ]+)\]\]/) do |match|
        name = $1
        link = name.downcase.gsub(/\s+/, '-')
        "[#{name}]({% post_url #{link} %})"
      end
    end

  end
end

