#!/bin/sh

set -e

# Run migrations if DB is reachable
if php artisan migrate --force; then
  echo "✅ Migrations completed"
else
  echo "⚠️ Migrations skipped (database not ready)"
fi

# Start PHP-FPM and Nginx via Supervisor
exec /usr/bin/supervisord -c /etc/supervisor.conf
