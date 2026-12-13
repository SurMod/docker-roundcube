<?php

// CalDAV Suite Configuration — auto-discovers calendars from Nextcloud
// The URL uses %u for the Roundcube username (email)

$config['caldav_suite_url'] = getenv('NEXTCLOUD_CALDAV_URL')
    ?: (rtrim(getenv('NEXTCLOUD_URL') ?: 'https://cloud.pedraja.es', '/') . '/remote.php/dav');

$config['caldav_suite_auth'] = 'basic';

// Auto-discover calendars and task lists per user
$config['caldav_suite_autodiscover'] = true;

// Refresh interval in seconds (15 minutes)
$config['caldav_suite_refresh_interval'] = 900;

// Default calendar color
$config['caldav_suite_default_color'] = '#3B82F6';
