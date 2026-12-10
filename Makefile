.PHONY: run db-up db-down migrate migration downgrade revision-history

run:
	uvicorn app.main:app --reload

db-up:
	docker compose up -d db

db-down:
	docker compose down

migrate:
	alembic upgrade head

migration:
	alembic revision --autogenerate -m "$(name)"

downgrade:
	alembic downgrade -1

revision-history:
	alembic history
