# domtom_radios_tabs.rb
# Ouvre des onglets de radios DOM-TOM dans le navigateur par défaut

CODES = %w[971 972 973 974 975 976 977 978 986 987 988]

# Répertoires de radios (génériques DOM-TOM)
DIRECTORIES = [
  "https://www.radio.fr/country/dom-tom",  # Radios DOM-TOM agrégées
  "https://www.domtomnews.com/radios/",    # Portail radios par territoires
  "https://radiome.fr/domtom"              # Accès rapide aux radios DOM-TOM
]

# Détection simple de la commande d’ouverture selon l’OS
def open_cmd
  host = RbConfig::CONFIG["host_os"]
  case host
  when /darwin/ then ["open"]
  when /linux/  then ["xdg-open"]
  when /mswin|mingw|cygwin/ then ["start"]
  else
    raise "OS non pris en charge: #{host}"
  end
end

def open_url(url)
  cmd = open_cmd
  if cmd.first == "start"
    system("cmd", "/c", "start", "", url) # Windows
  else
    system(cmd.first, url)                # macOS / Linux
  end
end

# Si des codes sont fournis en arguments, on les filtre (sinon on prend la liste par défaut)
codes = if ARGV.empty?
  CODES
else
  ARGV.select { |c| CODES.include?(c) }
end

puts "Ouverture des répertoires de radios DOM-TOM pour: #{codes.join(', ')}"

# Ouvre les répertoires génériques (ils couvrent l'ensemble des DOM-TOM)
DIRECTORIES.each { |url| open_url(url) }

