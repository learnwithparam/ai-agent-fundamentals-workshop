# AI Agent Fundamentals Workshop

Nine notebooks that build an AI agent in plain Python. This is teaching material. A learner must be able to clone it and run it.

## Commands
- `make setup` makes `.env` from `env.example` and installs the packages with uv.
- `make run` starts JupyterLab.
- `make check` runs the offline gate. It must print `check: 0 problems`.
- `make verify` runs every notebook on a real model. It needs a key and costs money.

## Layout
- `01-*.ipynb` to `09-*.ipynb`: the lessons, in order.
- `llm.py`: the only file that calls a model or names one. It is copied from the curriculum kit. Do not edit it here.
- `scripts/check.py` and `scripts/verify.py`: the gate and the paid proof, also from the kit.
- `docs/images/`: the picture in the README.

## Rules
- Every model call goes through `llm.py`. Do not send `temperature`.
- Notebook outputs in git come only from `make verify`. Clear the outputs of any cell you run by hand.
- Plain English in prose: short sentences, no em dashes.
- Pin package floors in `pyproject.toml` and keep `uv.lock` in git.
- Never break the first run. If you change setup, run it from a clean clone.
