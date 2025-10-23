#!/bin/sh
set -e

# If storage or cache dirs are missing, create them
if [ ! -d /var/www/html/storage ]; then
  mkdir -p /var/www/html/storage /var/www/html/bootstrap/cache
  chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
fi

# Start Supervisor (manages PHP-FPM and Nginx)
exec /usr/bin/supervisord -c /etc/supervisor.conf
