# So we have https://caffeineadvisor.com/caffeine-database/
# BUt no json :(
#  Lets make it json uwu
require 'faraday'
require 'json'
require 'nokogiri'
FIRST_URL = "https://caffeineadvisor.com/caffeine-database/"

def fetch_html(url)
  response = Faraday.get(url)
  response.body
end

# we must parse the big ol html 
def parse_html(html)
  doc = Nokogiri::HTML(html)
  #  return an error if there is no doc
  return [] unless doc
  return doc
end
# broken
def extract_data(doc)
 table =  doc.css("#tablepress-14")
 children = table.css("tbody")
 data = []
  children.each_with_index do |child, index|
    puts index
    puts child.css("a").first.attributes["href"].value
  end
end

html = fetch_html(FIRST_URL)
doc = parse_html(html)
extract_data(doc)