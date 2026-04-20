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
def extract_data(doc)
 table =  doc.css("#tablepress-14")
 children = table.css("tbody tr")
 data_l = []
 data = []
 children.each_with_index do |child, index|
    next unless child.css("a").first
    # puts index
    link =  child.css("a").first.attributes["href"].value
    data_l << link
 end

  puts "#{data_l.length} links found"
  data_l.each do |link|
    d = fetch_html(link)
    doc = parse_html(d)
    puts link
    data << extract_page_content(doc)
  end
  data
end

def extract_page_content(doc)
  info = {}
  info[:title] = doc.css('p[style="font-size:25px"] strong').text.strip
  caffeine_paras = doc.css('p[style="font-size:33px"]')
  info[:caffeine_content] = caffeine_paras.last&.text&.strip || ""
  info[:attributes] = {}
  attributes = doc.css("tr")
  attributes.each_with_index do |attr, index|
    els = attr.css("td")
    attrr = attr.children.first.text.strip
    attr_value = attr.children.last.text.strip
    info[:attributes][attrr] = attr_value
  end

  info[:best_buy_link] = doc.css('a[target="_blank"]').first&.attributes["href"]&.value if doc.css('a[target="_blank"]').first
  puts info
  info
end


html = fetch_html(FIRST_URL)
doc = parse_html(html)
d = extract_data(doc)

File.open("caffeine_data.json", "w") do |f|
  f.write(JSON.pretty_generate(d))
end