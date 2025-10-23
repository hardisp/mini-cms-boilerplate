# ===============================
# Laravel CMS Makefile (Local + Railway)
# ===============================

# Paths
APP_DIR=app
DEPLOY_DIR=deployment

# Commands
COMPOSE=docker compose -f $(DEPLOY_DIR)/docker-compose.yml
RAILWAY=railway

# ===============================
# 🐳 LOCAL DEVELOPMENT
# ===============================

build:
	$(COMPOSE) build

up:
	$(COMPOSE) up -d

down:
	$(COMPOSE) down

restart:
	$(COMPOSE) down && $(COMPOSE) up -d

ps:
	$(COMPOSE) ps

logs:
	$(COMPOSE) logs -f app

bash:
	$(COMPOSE) exec app sh

# ===============================
# ⚙️ LARAVEL SHORTCUTS
# ===============================

artisan:
	$(COMPOSE) exec app php artisan $(filter-out $@,$(MAKECMDGOALS))

composer:
	$(COMPOSE) exec app composer $(filter-out $@,$(MAKECMDGOALS))

npm:
	$(COMPOSE) exec app npm $(filter-out $@,$(MAKECMDGOALS))

npm-build:
	$(COMPOSE) exec app npm run build

reset-db:
	$(COMPOSE) exec app php artisan migrate:fresh --seed

mysql:
	$(COMPOSE) exec db mysql -u root -proot cms

# ===============================
# 🚀 RAILWAY DEPLOYMENT
# ===============================

# Deploy to Railway (Docker build)
deploy:
	@echo "🚀 Deploying to Railway..."
	$(RAILWAY) up --service=app --detach
	@echo "✅ Deployment triggered successfully."

# Tail logs from Railway environment
logs-prod:
	@echo "📜 Tailing logs from Railway production..."
	$(RAILWAY) logs -f

# Open Railway app in browser
open:
	$(RAILWAY) open

# Open interactive shell to Railway environment
prod-bash:
	@echo "🔐 Connecting to Railway environment shell..."
	$(RAILWAY) shell

# Run artisan command in Railway environment
prod-artisan:
	$(RAILWAY) run "php artisan $(filter-out $@,$(MAKECMDGOALS))"

# Connect to Railway DB (if MySQL)
prod-db:
	$(RAILWAY) connect mysql

# ===============================
# 🧰 UTILITIES
# ===============================

status:
	@echo "🔍 Local containers:" && $(COMPOSE) ps
	@echo "\n🌐 Railway status:" && $(RAILWAY) status

help:
	@echo ""
	@echo "📦 Laravel CMS Makefile — Local & Railway"
	@echo "==========================================="
	@echo "🐳 LOCAL COMMANDS"
	@echo "  make build           - Build Docker images"
	@echo "  make up              - Start local containers"
	@echo "  make down            - Stop local containers"
	@echo "  make restart         - Restart all containers"
	@echo "  make logs            - Tail local app logs"
	@echo "  make bash            - Enter app container shell"
	@echo ""
	@echo "⚙️  Laravel Helpers"
	@echo "  make artisan <cmd>   - Run artisan command"
	@echo "  make composer <cmd>  - Run composer command"
	@echo "  make npm <cmd>       - Run npm command"
	@echo "  make reset-db        - Rebuild DB and seed"
	@echo ""
	@echo "🚀 RAILWAY COMMANDS"
	@echo "  make deploy          - Deploy via Railway"
	@echo "  make logs-prod       - Tail logs from Railway"
	@echo "  make prod-bash       - Open shell in Railway env"
	@echo "  make prod-artisan X  - Run artisan in Railway"
	@echo "  make prod-db         - Connect to Railway MySQL"
	@echo "  make open            - Open deployed app in browser"
	@echo "  make status          - Show both local + Railway status"
	@echo ""
	@echo "🧾 Example:"
	@echo "  make artisan migrate"
	@echo "  make prod-artisan migrate"
	@echo ""

.PHONY: \
	build up down restart ps logs bash \
	artisan composer npm npm-build reset-db mysql \
	deploy logs-prod open prod-bash prod-artisan prod-db \
	status help
