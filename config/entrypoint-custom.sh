#!/bin/bash
# Appended by post-setup: allow iframe embedding for Nextcloud mail_roundcube app
CONFIG="/var/www/html/config/config.docker.inc.php"
if [ -f "$CONFIG" ] && ! grep -q "x_frame_options" "$CONFIG"; then
  echo "\$config['x_frame_options'] = false;" >> "$CONFIG"
fi

# Ensure config.inc.php has empty plugins array so docker config controls plugins
MAIN_CONFIG="/var/www/html/config/config.inc.php"
if [ -f "$MAIN_CONFIG" ]; then
  sed -i "s/\$config\['plugins'\] = \[.*\];/\$config['plugins'] = [];/" "$MAIN_CONFIG"
fi
