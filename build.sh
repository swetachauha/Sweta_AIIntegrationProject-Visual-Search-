#!/bin/bash
# Docker build and run script for Fashion Ordering System

# Build all Docker images
echo "Building Docker images..."

echo "1. Building Java Catalog Service..."
docker build -t fashion-java-catalog:latest ./Backend/Java

echo "2. Building Python Search Service..."
docker build -t fashion-python-search:latest ./Backend/Python

echo "3. Building Frontend..."
docker build -t fashion-frontend:latest ./Frontend/retail

echo "All images built successfully!"
echo ""
echo "Docker Images created:"
docker images --filter "reference=fashion*"

echo ""
echo "To run the containers, use:"
echo "  docker run -d -p 8080:8080 --name java-catalog fashion-java-catalog:latest"
echo "  docker run -d -p 8000:8000 --name python-search -e ANTHROPIC_API_KEY=your_key fashion-python-search:latest"
echo "  docker run -d -p 80:80 --name frontend fashion-frontend:latest"
echo ""
echo "Or use docker-compose:"
echo "  docker compose up -d"
