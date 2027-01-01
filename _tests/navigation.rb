# Run after bundle exec jekyll build --baseurl /how2ai-course
require 'nokogiri'
require 'uri'

def navigation(path)
  header = Nokogiri::HTML(File.read(path)).at_css('header.site-header')
  header.css('a.page-link').map do |link|
    uri = URI(link['href'])
    [link.text.strip, uri.host == 'mit-mi.github.io' ? uri.path : uri.to_s]
  end
end

%w[spring2025 fall2026].each do |term|
  expected = navigation("_site/#{term}/index.html")
  %w[schedule projects].each do |section|
    path = "_site/#{term}/#{section}/index.html"
    abort "Navigation differs from #{term} home on #{section}" unless navigation(path) == expected
  end
end
puts 'Both schedules and both project pages match their term homepages'
