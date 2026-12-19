COMPOSE_FILE = srcs/docker-compose.yml

COMPOSE = docker compose -f ${COMPOSE_FILE}

DATA_DIR = /home/iel-ouar/data

all : up

up :
	@mkdir -p $(DATA_DIR)/mariadb
	@mkdir -p $(DATA_DIR)/wordpress
	$(COMPOSE) up --build -d

down :
	$(COMPOSE) down

start :
	$(COMPOSE) start

stop :
	$(COMPOSE) stop

restart : down up

status :
	@echo "=== all containers status :"
	@docker ps
	@echo "\n=== all images status :"
	@docker images

clean :
	$(COMPOSE) down --rmi all

#fclean : cleans EVERYTHING to give 100% fresh strat (stopped containers , unused networks build cache , unused images)
fclean : clean
	@sudo rm -rf $(DATA_DIR)/mariadb
	@sudo rm -rf $(DATA_DIR)/wordpress
	docker system prune -af

re : fclean all

.PHONY: all up down strat stop clean fclean re restart