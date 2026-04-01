# ==============================================================================
# Variables
# ==============================================================================
LOGIN           = lorey
DATA_PATH       = /home/$(LOGIN)/data
COMPOSE_FILE    = srcs/docker-compose.yml
DOCKER_COMPOSE  = docker compose -f $(COMPOSE_FILE)

# ==============================================================================
# Main Rules (Required by 42 Subject)
# ==============================================================================

# Default rule: Setup directories, build images, and start containers
all:
	@echo "📁 Creating data directories for $(LOGIN)..."
	@mkdir -p $(DATA_PATH)/wordpress
	@mkdir -p $(DATA_PATH)/mariadb
	@echo "🚀 Building and starting containers..."
	@$(DOCKER_COMPOSE) up --build -d

# Stop and remove containers/networks, but keep volumes intact
down:
	@echo "🛑 Stopping and removing containers..."
	@$(DOCKER_COMPOSE) down

# Remove containers, networks, and images (Data on host remains)
clean:
	@echo "🧹 Cleaning up containers and images..."
	@$(DOCKER_COMPOSE) down -v --rmi all

# Nuke everything: clean + delete the physical data on the host machine
fclean: clean
	@echo "💥 Wiping all persistent data on the host machine..."
	@sudo rm -rf $(DATA_PATH)/wordpress
	@sudo rm -rf $(DATA_PATH)/mariadb
	@sudo rm -rf $(DATA_PATH)

# Clean everything and start from scratch
re: fclean all

# ==============================================================================
# Quality of Life / Developer Rules
# ==============================================================================

# Start existing containers without rebuilding
up:
	@echo "🟢 Starting existing containers..."
	@$(DOCKER_COMPOSE) up -d

# Rebuild images forcefully and restart
rebuild:
	@echo "🏗️ Forcing a rebuild of all images..."
	@$(DOCKER_COMPOSE) up --build -d

# Stop containers without removing them
stop:
	@echo "⏸️  Stopping containers..."
	@$(DOCKER_COMPOSE) stop

# Start stopped containers
start:
	@echo "▶️  Starting stopped containers..."
	@$(DOCKER_COMPOSE) start

# View real-time logs for all containers
logs:
	@echo "📋 Tailing logs (Press Ctrl+C to exit)..."
	@$(DOCKER_COMPOSE) logs -f

# Check the status of the containers
ps:
	@echo "📊 Container status:"
	@$(DOCKER_COMPOSE) ps

# Tell make that these aren't physical files
.PHONY: all down clean fclean re up rebuild stop start logs ps
