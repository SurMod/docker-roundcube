#!/bin/bash
# Solo se puede abrir dentro de una página del mismo dominio (Nextcloud, en /roundcube)
CONFIG="/var/www/html/config/config.docker.inc.php"
if [ -f "$CONFIG" ] && ! grep -q "x_frame_options" "$CONFIG"; then
  echo "\$config['x_frame_options'] = 'sameorigin';" >> "$CONFIG"
fi

# Ensure config.inc.php has empty plugins array so docker config controls plugins
MAIN_CONFIG="/var/www/html/config/config.inc.php"
if [ -f "$MAIN_CONFIG" ]; then
  sed -i "s/\$config\['plugins'\] = \[.*\];/\$config['plugins'] = [];/" "$MAIN_CONFIG"
fi
