#!/bin/bash

# Wait for MariaDB to be ready (max 60 seconds)
for i in $(seq 1 60); do
    if mariadb -h mariadb -u "$SQL_USER" -p"$(cat /run/secrets/db_password)" -e "SELECT 1;" &>/dev/null; then
        break
    fi
    sleep 1
done

DB_PASSWORD=$(cat /run/secrets/db_password)

if [ ! -f /var/www/wordpress/wp-config.php ]; then

    curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
    chmod +x wp-cli.phar
    mv wp-cli.phar /usr/local/bin/wp

    wp core download --allow-root

    wp config create --dbname=$SQL_DATABASE \
                     --dbuser=$SQL_USER \
                     --dbpass=$DB_PASSWORD \
                     --dbhost=mariadb \
                     --allow-root

    wp core install --url=$DOMAIN_NAME \
                    --title=$WP_TITLE \
                    --admin_user=$WP_ADMIN_USER \
                    --admin_password=$WP_ADMIN_PASSWORD \
                    --admin_email=$WP_ADMIN_EMAIL \
                    --allow-root

    wp user create $WP_USER $WP_USER_EMAIL \
                   --role=author \
                   --user_pass=$WP_USER_PASSWORD \
                   --allow-root

    chown -R www-data:www-data /var/www/wordpress
    chmod -R 755 /var/www/wordpress

fi

exec /usr/sbin/php-fpm7.4 -F
