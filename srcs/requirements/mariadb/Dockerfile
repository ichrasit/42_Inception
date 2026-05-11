FROM debian:bookworm

RUN apt update -y && apt install mariadb-server -y

COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/setup.sh /bin/setup.sh

RUN chmod +x /bin/setup.sh 

ENTRYPOINT ["/bin/setup.sh"]
