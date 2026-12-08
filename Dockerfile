# Use lightweight Debian base image
FROM debian:bookworm-slim

# Install application dependencies and fortune database
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Add cowsay to PATH
ENV PATH="/usr/games:${PATH}"

# Create non-root application user
RUN useradd --create-home --shell /bin/bash wisecow

# Set working directory
WORKDIR /app

# Copy application source
COPY wisecow.sh .

# Configure permissions
RUN chmod +x wisecow.sh && \
    chown -R wisecow:wisecow /app

# Run application as non-root user
USER wisecow

# Application port
EXPOSE 4499

# Start application
CMD ["./wisecow.sh"]