<?php

// CardDAV Configuration — auto-discovers addressbooks from Nextcloud
// %u = Roundcube username (email), %p = password

$prefs['nextcloud'] = [
    'name'         => 'Nextcloud',
    'username'     => '%u',
    'password'     => '%p',
    'url'          => (rtrim(getenv('NEXTCLOUD_URL') ?: 'https://cloud.pedraja.es', '/') . '/remote.php/dav/addressbooks/users/%u/'),
    'active'       => true,
    'readonly'     => false,
    'refresh_time' => '01:00:00',
    'fixed'        => ['name', 'username', 'password', 'url'],
    'hide'         => false,
];
