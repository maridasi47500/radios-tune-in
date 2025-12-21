# domtom_radios_tabs.rb
# Ouvre des onglets de radios DOM-TOM (TuneIn + RadioScope)

require 'rbconfig'

CODES = %w[971 972 973 974 975 976 977 978 986 987 988]

URLS = [
  "https://tunein.com/search/?query=guadeloupe",
  "https://tunein.com/search/?query=martinique",
  "https://tunein.com/search/?query=guyane",
  "https://tunein.com/search/?query=reunion",
  "https://tunein.com/search/?query=mayotte",
  "https://tunein.com/search/?query=saint-pierre-et-miquelon",
  "https://tunein.com/search/?query=polynesie",
  "https://tunein.com/search/?query=nouvelle-calédonie",
  "https://tunein.com/search/?query=wallis-et-futuna"
]

def open_cmd
  host = RbConfig::CONFIG["host_os"]
  case host
  when /darwin/ then "open"
  when /linux/  then "xdg-open"
  when /mswin|mingw|cygwin/ then "start"
  else raise "OS non pris en charge: #{host}"
  end
end

def open_url(url)
  cmd = open_cmd
  if cmd == "start"
    system("cmd", "/c", "start", "", url) # Windows
  else
    system(cmd, url)                      # macOS / Linux
  end
end

puts "Ouverture des radios DOM-TOM..."
URLS.each { |url| open_url(url) }

