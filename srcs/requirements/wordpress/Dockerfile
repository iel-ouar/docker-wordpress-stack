FROM debian:12

#install php-fpm for processing php , php-Mysql for database connection, and cURL
RUN apt update && apt install -y php-fpm php-mysql curl

#download the WP-cli tool to manage Wordpress via command line
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    #make the download file executable
    chmod +x wp-cli.phar && \
    #move it to binary folder so we can just type 'wc'
    mv wp-cli.phar /usr/local/bin/wp \
    #clean up APT cache to reduce the final image size
    && apt clean && rm -rf /var/lib/apt/lists/*

#copy the custom php-fpm configuration file 
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf
#copy the setup script
COPY tools/setup.sh /setup.sh

#make the setup executable
RUN chmod +x /setup.sh

#set the working directory where the wordpress files will live
WORKDIR /var/www/html

EXPOSE 9000

#define the command that runs when the container starts
CMD ["/setup.sh"]