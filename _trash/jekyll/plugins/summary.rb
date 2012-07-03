module Jekyll
  module AssetFilter
    def post_summary(post)
      html   = post["content"]
      pindex = html.index("</p>")
      output = html[0...pindex]
      output << %{ <a class="readmore" href="#{post["url"]}">Read more</a>}
      output << "</p>"
    end
    alias_method :page_summary, :post_summary
  end
end

Liquid::Template.register_filter(Jekyll::AssetFilter)
