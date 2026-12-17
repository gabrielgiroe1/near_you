#!/bin/bash

# Setup script for Neon database connections in production
echo "Setting up Neon database connections..."

# Check if DATABASE_URL is set
if [ -z "$DATABASE_URL" ]; then
  echo "Error: DATABASE_URL environment variable is not set"
  exit 1
fi

# Extract database name from URL
DB_NAME=$(echo $DATABASE_URL | sed 's/.*\/\([^?]*\).*/\1/')
echo "Primary database name: $DB_NAME"

# Create queue, cache, and cable database names
QUEUE_DB="${DB_NAME}_queue"
CACHE_DB="${DB_NAME}_cache"
CABLE_DB="${DB_NAME}_cable"

echo "Queue database: $QUEUE_DB"
echo "Cache database: $CACHE_DB"
echo "Cable database: $CABLE_DB"

echo "Setup complete!"