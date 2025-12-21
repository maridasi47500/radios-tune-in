# domtom_radios.rb
urls = [
  "https://www.radioscope.fr/lien/domtom/index.htm",
  "https://tunein.com/search/?query=guadeloupe",
  "https://tunein.com/radio/RCI-Guadeloupe-986-s17742/",
  "https://tunein.com/radio/Bel-Radio-Guadeloupe-s293179/",
  "https://tunein.com/radio/chantezouk-guadeloupe-971-s299695/",
  "https://tunein.com/radio/Guadeloupe-La-1ere-904-s24891/"
]

cmd = case RbConfig::CONFIG["host_os"]
      when /darwin/ then "open"
      when /linux/  then "xdg-open"
      when /mswin|mingw|cygwin/ then "start"
      else raise "OS non supporté"
      end

urls.each do |url|
  if cmd == "start"
    system("cmd", "/c", "start", "", url) # Windows
  else
    system(cmd, url)                      # macOS / Linux
  end
end

