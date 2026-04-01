#!/bin/bash

echo "🛑 Stopping all containers..."
if [ "$(docker ps -qa)" ]; then
    docker stop $(docker ps -qa)
    echo "🗑️  Removing all containers..."
    docker rm $(docker ps -qa)
fi

echo "🖼️  Removing all images..."
if [ "$(docker images -qa)" ]; then
    docker rmi -f $(docker images -qa)
fi

echo "🗄️  Removing all volumes..."
if [ "$(docker volume ls -q)" ]; then
    docker volume rm $(docker volume ls -q)
fi

echo "🌐 Removing all custom networks..."
if [ "$(docker network ls -q)" ]; then
    # We use 2>/dev/null || true because Docker will not let you delete default networks (bridge, host, none)
    docker network rm $(docker network ls -q) 2>/dev/null || true
fi

echo "🧹 Running deep system prune (clearing build caches and anonymous volumes)..."
docker system prune -a --volumes -f

echo "✅ Docker is completely wiped!"
