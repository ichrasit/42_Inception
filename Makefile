NAME = inception

all:
	@mkdir -p /home/muhaoz/data/mariadb
	@mkdir -p /home/muhaoz/data/wordpress
	@cd srcs && docker-compose up -d --build


down:
	@cd srcs && docker-compose down


re: down all

clean: down
	@docker system prune --all --force

fclean: clean
	@cd srcs && docker-compose down -v
	@sudo rm -rf /home/muhaoz/data/mariadb/*
	@sudo rm -rf /home/muhaoz/data/wordpress/*

.PHONY: all down re clean fclean