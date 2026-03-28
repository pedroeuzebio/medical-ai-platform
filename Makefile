# Nome dos serviços
SERVICE=api

# ========================
# 🚀 COMANDOS PRINCIPAIS
# ========================

up:
	docker-compose up --build

down:
	docker-compose down

build:
	docker-compose build

watch:
	docker-compose up

logs:
	docker-compose logs -f $(SERVICE)

restart:
	docker-compose down && docker-compose up --build

# ========================
# 🧹 LIMPEZA
# ========================

clean:
	docker-compose down -v --remove-orphans

prune:
	docker system prune -f

# ========================
# 🧠 BANCO DE DADOS
# ========================

db:
	docker exec -it medical-ai-db psql -U postgres

# ========================
# 🧪 DEBUG / SHELL
# ========================

sh:
	docker exec -it medical-ai-api sh

# ========================
# 📦 INSTALL LOCAL (opcional)
# ========================

install:
	npm install

# ========================
# 🔥 FULL RESET
# ========================

reset: clean up

# ========================
# 🧹 LINTING
# ========================

lint:
	docker exec -it medical-ai-api npm run lint

lint-fix:
	docker exec -it medical-ai-api npm run lint:fix