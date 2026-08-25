.PHONY: help install install-backend install-frontend dev-db stop-db backend dev-backend frontend dev-frontend build build-backend build-frontend docker-up docker-down docker-build docker-logs lint format test clean

# Default target
.DEFAULT_GOAL := help

# Colors for terminal output
CYAN  := \033[36m
GREEN := \033[32m
YELLOW:= \033[33m
RESET := \033[0m

help: ## Display available commands
	@echo "$(CYAN)========================================$(RESET)"
	@echo "$(GREEN)  Nisit-Diden Project Makefile Help     $(RESET)"
	@echo "$(CYAN)========================================$(RESET)"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(YELLOW)%-20s$(RESET) %s\n", $$1, $$2}'

## Dependency Management
install: install-backend install-frontend ## Install dependencies for both backend and frontend

install-backend: ## Download Go modules for backend
	@echo "$(GREEN)--> Installing Go dependencies...$(RESET)"
	cd backend && go mod download

install-frontend: ## Install NPM dependencies for frontend
	@echo "$(GREEN)--> Installing NPM dependencies...$(RESET)"
	cd frontend && npm install

## Database Management
dev-db: ## Start PostgreSQL and pgAdmin containers in background
	@echo "$(GREEN)--> Starting PostgreSQL and pgAdmin...$(RESET)"
	docker compose -f backend/docker-compose.yml up -d

stop-db: ## Stop PostgreSQL and pgAdmin containers
	@echo "$(YELLOW)--> Stopping PostgreSQL and pgAdmin...$(RESET)"
	docker compose -f backend/docker-compose.yml down

## Local Development
dev-backend: backend ## Alias for backend
backend: ## Run backend server locally (Go Fiber)
	@echo "$(GREEN)--> Starting backend server (http://localhost:8080)...$(RESET)"
	cd backend && go run main.go

dev-frontend: frontend ## Alias for frontend
frontend: ## Run frontend dev server (Next.js)
	@echo "$(GREEN)--> Starting frontend dev server (http://localhost:3000)...$(RESET)"
	cd frontend && npm run dev

## Build
build: build-backend build-frontend ## Build both backend binary and frontend Next.js production bundle

build-backend: ## Build backend Go binary
	@echo "$(GREEN)--> Building Go backend binary...$(RESET)"
	cd backend && go build -o main ./main.go

build-frontend: ## Build frontend Next.js production bundle
	@echo "$(GREEN)--> Building frontend bundle...$(RESET)"
	cd frontend && npm run build

## Docker Compose
docker-up: ## Start all services with Docker Compose
	@echo "$(GREEN)--> Starting Docker Compose services...$(RESET)"
	docker compose up -d

docker-down: ## Stop and remove all Docker Compose services
	@echo "$(YELLOW)--> Stopping Docker Compose services...$(RESET)"
	docker compose down

docker-build: ## Build local Docker images for backend and frontend
	@echo "$(GREEN)--> Building Docker images...$(RESET)"
	docker build -t nisit-diden-backend:latest ./backend
	docker build -t nisit-diden-frontend:latest ./frontend

docker-logs: ## View and follow logs from Docker Compose
	docker compose logs -f

## Code Quality & Testing
lint: ## Run linter on frontend and backend
	@echo "$(GREEN)--> Running Go vet...$(RESET)"
	cd backend && go vet ./...
	@echo "$(GREEN)--> Running ESLint on frontend...$(RESET)"
	cd frontend && npm run lint

format: ## Format Go source code
	@echo "$(GREEN)--> Formatting Go code...$(RESET)"
	cd backend && go fmt ./...

test: ## Run backend tests
	@echo "$(GREEN)--> Running tests...$(RESET)"
	cd backend && go test -v ./...

## Cleanup
clean: ## Clean built binaries and temporary files
	@echo "$(YELLOW)--> Cleaning artifacts...$(RESET)"
	rm -f backend/main
	rm -rf frontend/.next
