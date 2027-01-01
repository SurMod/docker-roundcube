#!/bin/bash
# Pone en plugins/ las extensiones de la imagen que pida ROUNDCUBEMAIL_PLUGINS.
# Una ya instalada a mano no se toca, salvo la verificación en dos pasos: las
# versiones viejas se podían saltar.
D=/var/www/html/plugins
mkdir -p "$D"
for e in $(echo "$ROUNDCUBEMAIL_PLUGINS" | tr ',' ' '); do
  o="/usr/src/extensiones/$e"
  [ -d "$o" ] || continue
  if [ -d "$D/$e" ]; then
    cmp -s "$o/.imagen" "$D/$e/.imagen" && continue
    [ -f "$D/$e/.imagen" ] || [ "$e" = twofactor_gauthenticator ] || continue
  fi
  rm -rf "$D/$e.nueva" && cp -r "$o" "$D/$e.nueva" && rm -rf "$D/$e" && mv "$D/$e.nueva" "$D/$e" && echo "Extensión $e puesta"
done
exit 0
