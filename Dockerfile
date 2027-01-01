# Extensiones con version fija: se bajan por su commit y solo viaja lo que usan
FROM alpine/git:v2.49.1 AS extensiones
RUN set -e; mkdir /ext; \
    baja() { git init -q "/ext/$1"; cd "/ext/$1"; git fetch -q --depth 1 "https://github.com/$2" "$3"; git checkout -q FETCH_HEAD; \
      rm -rf .git .github screenshots docs tests docker-compose.yaml; echo "$3" > .imagen; }; \
    baja twofactor_gauthenticator alexandregz/twofactor_gauthenticator de6b2921faed3677b847de3586f2f2f52ca944a4; \
    baja thunderbird_labels mike-kfed/roundcube-thunderbird_labels 2c106a3db230a3dc097c3495a9028ad8b0a7bcab; \
    baja tls_icon GermanCoding/Roundcube_TLS_Icon feac2cc8a2ed9b5e4c50adcd3273ae400ede4b6c; \
    baja applecolorflags foorschtbar/applecolorflags fda52786d35b3886a309c7e91067a29885ce23de; \
    baja show_folder_size jfcherng-roundcube/plugin-show-folder-size 45c9364e914f261fd0c527bdf8ebdd6d64afc1e2
COPY config/plugins/twofactor_gauthenticator/config.inc.php /ext/twofactor_gauthenticator/config.inc.php

FROM roundcube/roundcubemail:1.7.6-apache

RUN apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/*

RUN cd /var/www/html && \
    composer require \
      slohmaier/roundcube_caldav_suite:^1.1 \
      --no-scripts --no-interaction --prefer-dist

COPY config/plugins/roundcube_caldav_suite/config.inc.php \
     /var/www/html/plugins/roundcube_caldav_suite/config.inc.php

COPY config/plugins/carddav/config.inc.php \
     /var/www/html/plugins/carddav/config.inc.php

COPY config/apache-roundcube.conf /etc/apache2/conf-enabled/roundcube-alias.conf

COPY config/entrypoint-custom.sh /entrypoint-tasks/post-setup/99-custom-config.sh
RUN chmod +x /entrypoint-tasks/post-setup/99-custom-config.sh

RUN rm -rf /var/www/html/plugins/export_provisioning

# Se copian al arrancar las que pida ROUNDCUBEMAIL_PLUGINS y falten o sean de otra version
COPY --from=extensiones /ext /usr/src/extensiones
COPY config/extensiones.sh /entrypoint-tasks/pre-setup/10-extensiones.sh
RUN chmod +x /entrypoint-tasks/pre-setup/10-extensiones.sh
