
all : up

up : 
	mkdir -p /home/ttero/data/Inception/srcs/wordpress
	mkdir -p /home/ttero/data/Inception/srcs/mariadb
	mkdir -p /home/ttero/data/Inception/srcs/nginx/certs
	docker-compose -f ./srcs/docker-compose.yml up -d

down : 
	docker-compose -f ./srcs/docker-compose.yml down

stop : 
	docker-compose -f ./srcs/docker-compose.yml stop

start : 
	docker-compose -f ./srcs/docker-compose.yml start

build:
	docker-compose -f ./srcs/docker-compose.yml build 

rebuild: down build up

status : 
	@docker ps

