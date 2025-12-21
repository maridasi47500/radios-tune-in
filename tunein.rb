require "open-uri"
require 'rubygems'
require 'active_support/all'
require "json"
require "nokogiri"
URLS = [
  "guadeloupe",
  "martinique",
  "guyane",
  "reunion",
  "mayotte",
  "saint-pierre-et-miquelon",
  "polynesie",
  "nouvelle-calédonie",
  "wallis-et-futuna"
]
@listradios=[]
URLS.each do |url|
    @x=Nokogiri::HTML(URI.open("https://tunein.com/search/?query=#{url.parameterize}"))

    @x.css("[class*='container-items-module__container']").each do |y|
        if y.css("[data-title=Stations]")[0]
            y.css("[data-testid=guideItemTitleContainer] [data-testid=guideItemTitle]").each do |h|
                @listradios << h.text
            end
        end
    end
end
File.write("nomradiostunein.json", {"radios": @listradios}.to_json)
