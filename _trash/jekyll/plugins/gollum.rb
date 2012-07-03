module Jekyll
  module Convertible

    # Callback for plugins to preprocess content prior to templating.
    def preprocess(content)
      content = process_wikiwords(content)
      content = process_highlight(content)
    end

    # Support for WikiWords (basically).
    def process_wikiwords(full_document)
      doc = full_document.dup
      doc.gsub!(/\[\[([A-Za-z0-9_\-\ ]+)\]\]/) do |match|
        name = $1
        link = name.downcase.gsub(/\s+/, '-')
        "[#{name}]({% post_url #{link} %})"
      end
      return doc
    end

    # Highlights should be raw.
    def process_highlight(full_document)
      doc = full_document.dup
      doc.gsub!(/```(.*?)\n(.*?)\n```/m) do |match|
        "```#{$1}\n{% raw %}\n#{$2}\n{% endraw %}\n```"
      end
      return doc
    end

  end
end

