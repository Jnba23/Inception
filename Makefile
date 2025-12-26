setup:
	@sudo mkdir -p /home/${USER}/data/mdb
	@sudo mkdir -p /home/${USER}/data/wp
	@sudo mkdir -p /home/${USER}/data/adminer
	@sudo mkdir -p /home/${USER}/data/portainer

up: setup
	docker-compose up -d --build
	@echo "Conatainers started !"

down:
	@echo "Containers down !"
	docker-compose down

restart: down up

clean: down
	@echo "Docker Containers and Networks removed !"
	@docker system prune -af > /dev/null 2>&1

fclean: clean
	@echo "Full clean up !"
	@echo "Removing all data from /home/${USER}/data !"
	@sudo rm -rf /home/${USER}/data/*
	@sudo rm -rf /home/${USER}/data/.init_complete

re: fclean up