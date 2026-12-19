#! /bin/bash

#exit immediatly if any command with a non zero status
set -e

#create the directory for Wordpress files
mkdir -p /var/www/html

#move into the wordpress directory
cd /var/www/html

#check if wp-config.php exists , if not that mean wordpress isn't installed yet
if [ ! -f wp-config.php ];
then
    #download the core wordpress files
    wp core download --allow-root

    #create the configuration file linking to the MariaDB container 
    wp config create \
        --dbname=${MYSQL_DATABASE} \
        --dbuser=${MYSQL_USER} \
        --dbpass=${MYSQL_PASSWORD} \
        --dbhost=mariadb:3306 \
        --allow-root
    
    # install core wordpress , and config wp admin
    wp core install \
        --url="https://${DOMAIN_NAME}" \
        --title="${WP_TITLE}" \
        --admin_user=${WP_ADMIN_USER} \
        --admin_password=${WP_ADMIN_PASSWORD} \
        --admin_email=${WP_ADMIN_EMAIL} \
        --allow-root

    # create a secondary user as required by the subject
    wp user create \
        ${WP_USER} \
        ${WP_USER_EMAIL} \
        --user_pass=${WP_USER_PASSWORD} \
        --allow-root
fi

# run PHP-FPM in the foreground (-F ) so the conatiner stays alive
exec php-fpm8.2 -F