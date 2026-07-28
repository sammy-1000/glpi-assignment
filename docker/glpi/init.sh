#!/bin/sh
set -e

MARKER=/var/glpi/config/.init_done

if test -f "$MARKER"; then
  echo "Post-install setup already completed, skipping."
  exit 0
fi

echo "Waiting for GLPI installation..."
until test -f /var/glpi/config/config_db.php; do
  sleep 5
done

echo "Running database update..."
until /var/www/glpi/bin/console database:update --no-interaction; do
  echo "Database update not ready yet, retrying..."
  sleep 5
done

echo "Enabling timezone support..."
/var/www/glpi/bin/console database:enable_timezones --no-interaction

touch "$MARKER"
echo "Post-install setup complete."
