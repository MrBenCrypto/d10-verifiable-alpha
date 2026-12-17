FROM python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install core Python stack for quant sweeps & Arweave provenance
RUN pip install --no-cache-dir \
    requests \
    numpy \
    pandas \
    pydantic

# Copy agent source (added in Sprint 1)
COPY . /app

# Default entrypoint for burst audit execution
CMD ["python3", "-c", "print('[D10 VERIFIABLE ALPHA] Container online. Ready for Nosana GPU burst sweep.')"]
