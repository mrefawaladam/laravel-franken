# Makefile untuk memudahkan deployment dan development

.PHONY: help dev prod build test clean logs

# Default target
help: ## Menampilkan bantuan
	@echo "Laravel FrankenPHP - Development & Production Commands"
	@echo "=================================================="
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# Development Commands
dev: ## Menjalankan aplikasi dalam mode development
	@echo "🚀 Starting development environment..."
	docker-compose -f docker-compose.dev.yml up --build

dev-detached: ## Menjalankan development dalam background
	@echo "🚀 Starting development environment (detached)..."
	docker-compose -f docker-compose.dev.yml up -d --build

dev-logs: ## Menampilkan logs development
	docker-compose -f docker-compose.dev.yml logs -f

dev-stop: ## Menghentikan development environment
	docker-compose -f docker-compose.dev.yml down

dev-clean: ## Membersihkan development environment
	docker-compose -f docker-compose.dev.yml down -v --remove-orphans
	docker system prune -f

# Production Commands
prod: ## Menjalankan aplikasi dalam mode production
	@echo "🏭 Starting production environment..."
	docker-compose -f docker-compose.prod.yml up --build -d

prod-logs: ## Menampilkan logs production
	docker-compose -f docker-compose.prod.yml logs -f

prod-stop: ## Menghentikan production environment
	docker-compose -f docker-compose.prod.yml down

prod-restart: ## Restart production environment
	docker-compose -f docker-compose.prod.yml restart

# Build Commands
build-dev: ## Build development image
	docker build -f Dockerfile.optimized --target development -t laravel-frankenphp:dev .

build-prod: ## Build production image
	docker build -f Dockerfile.optimized --target production -t laravel-frankenphp:prod .

build-all: ## Build semua images
	@echo "🔨 Building all images..."
	$(MAKE) build-dev
	$(MAKE) build-prod

# Testing Commands
test: ## Menjalankan tests
	docker-compose -f docker-compose.dev.yml exec app php artisan test

test-coverage: ## Menjalankan tests dengan coverage
	docker-compose -f docker-compose.dev.yml exec app php artisan test --coverage

# Database Commands
migrate: ## Menjalankan migrations
	docker-compose -f docker-compose.dev.yml exec app php artisan migrate

migrate-fresh: ## Fresh migration dengan seeding
	docker-compose -f docker-compose.dev.yml exec app php artisan migrate:fresh --seed

# Cache Commands
cache-clear: ## Membersihkan semua cache
	docker-compose -f docker-compose.dev.yml exec app php artisan cache:clear
	docker-compose -f docker-compose.dev.yml exec app php artisan config:clear
	docker-compose -f docker-compose.dev.yml exec app php artisan route:clear
	docker-compose -f docker-compose.dev.yml exec app php artisan view:clear

cache-optimize: ## Optimasi cache untuk production
	docker-compose -f docker-compose.prod.yml exec app php artisan config:cache
	docker-compose -f docker-compose.prod.yml exec app php artisan route:cache
	docker-compose -f docker-compose.prod.yml exec app php artisan view:cache
	docker-compose -f docker-compose.prod.yml exec app php artisan event:cache

# Monitoring Commands
logs: ## Menampilkan semua logs
	docker-compose logs -f

health: ## Cek health status
	@echo "🏥 Checking application health..."
	@curl -f http://localhost:8000/health || echo "❌ Health check failed"

metrics: ## Menampilkan metrics
	@echo "📊 Application metrics:"
	@curl -s http://localhost:8000/metrics || echo "❌ Metrics endpoint not available"

# Cleanup Commands
clean: ## Membersihkan semua containers dan images
	docker-compose down -v --remove-orphans
	docker system prune -af
	docker volume prune -f

clean-all: ## Membersihkan semua termasuk unused images
	$(MAKE) clean
	docker image prune -af

# Quick Commands
quick-dev: ## Quick development setup
	@echo "⚡ Quick development setup..."
	cp .env.dev .env
	$(MAKE) dev

quick-prod: ## Quick production setup
	@echo "⚡ Quick production setup..."
	cp .env.prod .env
	$(MAKE) prod
