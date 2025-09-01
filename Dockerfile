# Use official MinIO image
FROM minio/minio:latest

# Set environment variables (Railway will override via dashboard)
ENV MINIO_ROOT_USER=${MINIO_ROOT_USER}
ENV MINIO_ROOT_PASSWORD=${MINIO_ROOT_PASSWORD}

# Expose MinIO API and Console ports
EXPOSE 9000 9001

# Create data directory (optional, for persistence in container)
VOLUME ["/data"]

# Start MinIO server with console
CMD ["server", "/data", "--console-address", ":9001"]
