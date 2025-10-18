module Simple

  class Builder

    class << self

      def find_link_element_attributes(doc)
        doc.xpath('//@href | //@src')
      end

      def find_head_element(doc)
        doc.at_xpath('/html/head')
      end

      def find_body_element(doc)
        doc.at_xpath('/html/body')
      end

      def find_title_element(doc)
        find_head_element(doc).at_xpath('title')
      end

      def find_meta_info(doc)
        find_head_element(doc).xpath('meta[@name]').map do |meta|
          [meta['name'], meta['content']]
        end.to_h
      end

      def replace_element(doc, xpath, &block)
        doc.xpath(xpath).each do |elem|
          elem.replace(yield(elem))
        end
      end

      def string_to_html(str)
        escaped = str.gsub(/[&<>]/,
          '&' => '&amp;',
          '<' => '&lt;',
          '>' => '&gt;')
        quoted = RubyPants.new(escaped).to_html
        html = parse_html_fragment(quoted)
        para = (para = html.at_xpath('p')) ? para.children : html
        para.to_html
      end

    end

  end

end