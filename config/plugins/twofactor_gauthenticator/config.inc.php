<?php

// Cada usuario la activa si quiere en Configuración; nadie queda obligado
$rcmail_config['force_enrollment_users'] = false;

// Ninguna IP se salta el código
$rcmail_config['whitelist'] = array();

// «Recordar este equipo 30 días»
$rcmail_config['allow_save_device_30days'] = true;

// La clave de cada usuario se guarda cifrada en la base
$rcmail_config['twofactor_pref_encrypt'] = true;
