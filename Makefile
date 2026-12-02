.PHONY: help setup install dev run check verify build up down logs shell clean
.DEFAULT_GOAL := help

help: ## Show this help
	@echo "AI Agent Fundamentals Workshop"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

setup: ## Make .env from env.example and install the packages
	@command -v uv >/dev/null 2>&1 || { echo "uv is missing. Install it: https://docs.astral.sh/uv/getting-started/installation/"; exit 1; }
	@if [ -f .env ]; then echo ".env already exists"; else cp env.example .env && echo "Made .env. Paste your ANTHROPIC_API_KEY into it."; fi
	uv sync

install: ## Install the packages
	uv sync

dev: setup run ## Set up, then start JupyterLab

run: ## Start JupyterLab at http://localhost:8888
	uv run jupyter lab --port=8888

check: ## Check the notebooks and docs offline (no key needed)
	uv run python scripts/check.py

verify: ## Run every notebook on a real model (needs a key, costs money)
	uv run python scripts/verify.py

build: ## Build the Docker image
	docker compose build

up: ## Start JupyterLab in Docker at http://localhost:8888
	docker compose up -d

down: ## Stop the Docker container
	docker compose down

logs: ## Show the Docker logs
	docker compose logs -f

shell: ## Open a shell in the Docker container
	docker compose exec jupyter /bin/bash

clean: ## Remove the virtual environment and caches
	rm -rf .venv
	find . -type d \( -name __pycache__ -o -name .ipynb_checkpoints \) -prune -exec rm -rf {} +
