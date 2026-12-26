.PHONY: up down logs psql schemas format lint

up:
	docker compose up -d --wait

down:
	docker compose down

logs:
	docker compose logs -f db

psql:
	docker compose exec db sh -c 'psql -U "$$POSTGRES_USER" -d "$$POSTGRES_DB"'

schemas:
	docker compose exec -T db sh -c 'psql -v ON_ERROR_STOP=1 -U "$$POSTGRES_USER" -d "$$POSTGRES_DB"' < sql/00_schemas.sql

format:
	uv run ruff check --fix .
	uv run ruff format .
	uv run sqlfluff fix sql/

lint:
	uv run ruff check .
	uv run ruff format --check .
	uv run sqlfluff lint sql/