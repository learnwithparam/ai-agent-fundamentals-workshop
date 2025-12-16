FROM python:3.11-slim
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /workspace

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js (needed for MCP servers if any, and good practice)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
    && apt-get install -y nodejs \
    && rm -rf /var/lib/apt/lists/*

# Copy project definition
COPY pyproject.toml .

# Install Python dependencies
# --frozen cannot be used yet as there is no lockfile probably?
# Actually we should generate one, but for now we can just sync.
# If we had uv.lock we would copy it too.
# Let's assume we might generate it.
# Ideally the user runs make dev locally which generates uv.lock.
# For now, we just copy pyproject.toml and run uv sync.
RUN uv sync

# Expose JupyterLab port
EXPOSE 8888

# Set environment variables
ENV JUPYTER_ENABLE_LAB=yes
ENV PYTHONUNBUFFERED=1
# Add venv to PATH
ENV PATH="/workspace/.venv/bin:$PATH"

# Create a non-root user
RUN useradd -m -s /bin/bash jupyter
RUN chown -R jupyter:jupyter /workspace

USER jupyter

# Start JupyterLab
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
