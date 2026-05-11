FROM debian:bookworm

RUN apt update && apt install -y php8.2 php8.2-fpm php8.2-mysql mariadb-client curl wget

RUN mkdir -p /run/php

RUN mkdir -p /var/www/wordpress
WORKDIR /var/www/wordpress

COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

COPY tools/setup.sh /bin/setup.sh

RUN chmod +x /bin/setup.sh

ENTRYPOINT ["/bin/setup.sh"]