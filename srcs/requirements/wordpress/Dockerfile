FROM debian:bullseye

RUN apt update -y && apt install -y php7.4 php-fpm php-mysql mariadb-client curl wget

RUN mkdir -p /run/php

RUN mkdir -p /var/www/wordpress
WORKDIR /var/www/wordpress

COPY conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf

COPY tools/setup.sh /bin/setup.sh

RUN chmod +x /bin/setup.sh

ENTRYPOINT ["/bin/setup.sh"]