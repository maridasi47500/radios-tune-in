# domtom_radios_tabs.rb
# Ouvre des onglets de radios DOM-TOM (TuneIn + RadioScope)

require 'rbconfig'

CODES = %w[971 972 973 974 975 976 977 978 986 987 988]

URLS = [
  # Portails généraux

  # Guadeloupe (971)
  "https://tunein.com/search/?query=guadeloupe",
  "https://tunein.com/radio/RCI-Guadeloupe-986-s17742/",
  "https://www.radiokarata.com",
  "https://tunein.com/radio/%C3%89couter-en-continu-Cartagena-r100715/",
  "https://tunein.com/search/?query=belem%20brazil",
  "https://tunein.com/search/?query=maranhao%20brazil",
"https://tunein.com/search/?query=sao%20luis%20maranhao",

  # Martinique (972)
  "https://tunein.com/search/?query=martinique",

  # Guyane (973)
  "https://tunein.com/search/?query=guyane",

  # Réunion (974)
  "https://tunein.com/search/?query=reunion",

  # Mayotte (976)
  "https://tunein.com/search/?query=mayotte",

  # Saint-Pierre-et-Miquelon (975)
  "https://tunein.com/search/?query=saint-pierre-et-miquelon",

  # Polynésie (987)
  "https://tunein.com/search/?query=polynesie",

  # Nouvelle-Calédonie (988)
  "https://tunein.com/search/?query=nouvelle-calédonie",

  # Wallis-et-Futuna (986)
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

