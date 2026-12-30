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
