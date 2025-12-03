require 'net/http'
require 'json'
require 'uri'

module Jekyll
  class InspirehepCitationsTag < Liquid::Tag
    def initialize(tag_name, inspirehep_id, tokens)
      super
      @inspirehep_id = inspirehep_id.strip
    end

    def render(context)
      # Pipe parameter through Liquid to make additional replacements possible
      inspirehep_id = Liquid::Template.parse(@inspirehep_id).render(context).strip
      
      return "0" if inspirehep_id.empty?

      begin
        # Fetch citation count from InspireHEP API
        uri = URI("https://inspirehep.net/api/literature/#{inspirehep_id}")
        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = true
        http.read_timeout = 5
        http.open_timeout = 5

        request = Net::HTTP::Get.new(uri)
        request['Accept'] = 'application/json'
        
        response = http.request(request)
        
        if response.code == '200'
          data = JSON.parse(response.body)
          citation_count = data.dig('metadata', 'citation_count') || 0
          citation_count.to_s
        else
          "0"
        end
      rescue => e
        # Return 0 if there's any error (network, parsing, etc.)
        Jekyll.logger.warn("InspireHEP", "Failed to fetch citation count for #{inspirehep_id}: #{e.message}")
        "0"
      end
    end
  end
end

Liquid::Template.register_tag('inspirehep_citations', Jekyll::InspirehepCitationsTag)

