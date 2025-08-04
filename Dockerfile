FROM python:3.11-slim

# Install system dependencies for Pandoc, TeX, WeasyPrint
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        pandoc \
        texlive-latex-base \
        texlive-fonts-recommended \
        texlive-latex-extra \
        libcairo2 \
        libpango1.0-0 \
        libgdk-pixbuf2.0-0 \
        libffi-dev \
        libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
RUN pip install --no-cache-dir \
        mkdocs \
        mkdocs-material \
        weasyprint \
        pypandoc

# Set working directory
WORKDIR /docs
COPY . .

# Expose port for MkDocs
EXPOSE 8000

# Default command
CMD ["mkdocs", "serve", "-a", "0.0.0.0:8000"]
