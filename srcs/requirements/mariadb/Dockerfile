FROM debian:buster


RUN apt-get update -y && apt-get install mariadb-server -y
RUN apt-get update && apt-get install -y default-mysql-client

COPY ./conf/50-server.cnf /etc/mysql/mariadb.conf.d/


COPY ./tools/script.sh /


RUN chmod +x /script.sh
CMD ["/script.sh"]
#docker exec -it mariadb mysql -u ss -p 
