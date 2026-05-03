#!/bin/bash

# Create directory to use in nginx container later and also to setup the WordPress conf
mkdir -p /var/www/
mkdir -p /var/www/html

cd /var/www/html

# Remove any existing WordPress files
rm -rf *

# Download WP-CLI
curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
chmod +x wp-cli.phar
mv wp-cli.phar /usr/local/bin/wp

# Download WordPress
wp core download --allow-root

# Copy the sample config to wp-config.php
mv /var/www/html/wp-config-sample.php /var/www/html/wp-config.php
mv /wp-config.php /var/www/html/wp-config.php

# Update wp-config.php with database information from .env
sed -i -r "s/db1/$db_name/" wp-config.php
sed -i -r "s/user/$db_user/" wp-config.php
sed -i -r "s/pwd/$db_pwd/" wp-config.php

# Run WordPress installation if it's not already installed
if ! wp core is-installed --allow-root; then
  wp core install --url=$DOMAIN_NAME/ --title=$WP_TITLE --admin_user=$WP_ADMIN_USR --admin_password=$WP_ADMIN_PWD --admin_email=$WP_ADMIN_EMAIL --skip-email --allow-root
fi

# Regardless of whether WordPress is installed, update the WP title and admin user info
wp option update blogname "$WP_TITLE" --allow-root
wp user update $WP_ADMIN_USR --user_pass=$WP_ADMIN_PWD --user_email=$WP_ADMIN_EMAIL --allow-root

# Create WordPress user with a specific role
wp user create $WP_USR $WP_EMAIL --role=author --user_pass=$WP_PWD --allow-root

# Install and activate Astra theme
wp theme install astra --activate --allow-root

# Install and activate Redis cache plugin
wp plugin install redis-cache --activate --allow-root

# Update all plugins
wp plugin update --all --allow-root

# Set PHP-FPM to listen on port 9000 (update for PHP 7.3 FPM)
sed -i 's/listen = \/run\/php\/php7.3-fpm.sock/listen = 9000/g' /etc/php/7.3/fpm/pool.d/www.conf

# Create missing PHP runtime directory
mkdir /run/php

# Enable Redis cache
wp redis enable --allow-root

# Start PHP-FPM in foreground
/usr/sbin/php-fpm7.3 -F