FROM debian:bookworm

RUN apt-get update -y && apt-get install -y nginx openssl

COPY conf/nginx.conf /etc/nginx/conf.d/default.conf

COPY tools/setup.sh /bin/setup.sh

RUN chmod +x /bin/setup.sh

ENTRYPOINT ["/bin/setup.sh"]
