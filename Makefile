COMPOSE_FILE = srcs/docker-compose.yml

COMPOSE = docker compose -f ${COMPOSE_FILE}

ifndef HOME
$(error HOME must be set)
endif
DATA_DIR := $(HOME)/data

all : up

up :
	@mkdir -p "$(DATA_DIR)/mariadb"
	@mkdir -p "$(DATA_DIR)/wordpress"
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

# Preserve database and site files when rebuilding the stack.
fclean :
	$(COMPOSE) down --rmi all --volumes

re : fclean
	$(MAKE) up

.PHONY: all up down start stop clean fclean re restart
