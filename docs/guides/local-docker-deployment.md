# Local Docker Deployment Guide

This guide will help you deploy the Task Tracker app locally using Docker and docker-compose.

## Prerequisites

- Docker installed ([Get Docker](https://docs.docker.com/get-docker/))
- Docker Compose installed (included with Docker Desktop)
- Git (to clone the repository)

## Quick Start

### 1. Set up environment variables

First, you need to get your Rails master key and create a `.env` file:

```bash
# Copy the example file
cp .env.example .env

# Get your Rails master key
cat config/master.key
```

Edit the `.env` file and replace `your_master_key_here` with the value from `config/master.key`:

```bash
RAILS_MASTER_KEY=your_actual_master_key_from_config_folder
```

### 2. Build and start the services

```bash
# Build the Docker images
docker-compose build

# Start all services (web + database)
docker-compose up -d
```

The `-d` flag runs containers in detached mode (in the background).

### 3. Access your application

Once the containers are running, access the app at:

- **Web UI**: [http://localhost:3003](http://localhost:3003)
- **Job Dashboard**: [http://localhost:3003/jobs](http://localhost:3003/jobs)

## What Gets Deployed

The docker-compose setup creates two services:

1. **db** - PostgreSQL 15 database
2. **web** - Rails application server (via Thruster) with Solid Queue running inline

## Data Persistence

Your data is stored in Docker volumes:

- `postgres_data` - Database files
- `storage_data` - Uploaded files and Active Storage data

These volumes persist even when containers are stopped or removed.

## Common Operations

### View logs

```bash
# View all logs
docker-compose logs

# View logs for a specific service
docker-compose logs web
docker-compose logs db

# Follow logs in real-time
docker-compose logs -f web
```

### Stop the application

```bash
# Stop all services
docker-compose down

# Stop and remove volumes (WARNING: This deletes all data!)
docker-compose down -v
```

### Restart services

```bash
# Restart all services
docker-compose restart

# Restart a specific service
docker-compose restart web
```

### Run Rails commands

```bash
# Open Rails console
docker-compose exec web bundle exec rails console

# Run migrations
docker-compose exec web bundle exec rails db:migrate

# Load seed data
docker-compose exec web bundle exec rails db:seed

# Load the 10,000 task demo
docker-compose exec web bundle exec rails db:seed:backlog
```

### Access the database

```bash
# Connect to PostgreSQL
docker-compose exec db psql -U postgres -d task_tracker_production

# Or from your host machine (if you have psql installed)
psql -h localhost -U postgres -d task_tracker_production
```

### Rebuild after code changes

If you make changes to the code:

```bash
# Rebuild and restart
docker-compose build
docker-compose up -d
```

## Troubleshooting

### Port already in use

If port 3003 is already in use, edit `docker-compose.yml` and change:

```yaml
ports:
  - "8080:80"  # Change 3003 to any available port
```

### Database connection issues

If the web service can't connect to the database:

```bash
# Check if database is healthy
docker-compose ps

# Restart database
docker-compose restart db

# Check database logs
docker-compose logs db
```

### Reset everything

If things get messed up, you can reset everything:

```bash
# Stop and remove all containers and volumes
docker-compose down -v

# Remove all images
docker-compose down --rmi all

# Start fresh
docker-compose build
docker-compose up -d
```

## Production Considerations

This setup is optimized for local single-user deployment. For production deployments:

- Use separate database servers
- Configure proper backups
- Set up SSL/TLS certificates
- Use environment-specific secrets
- Configure monitoring and logging
- Set resource limits

See [deployment.md](deployment.md) for cloud deployment options.

## Architecture

```
┌─────────────────────────────────────────┐
│          Your Computer (localhost)       │
│                                          │
│  ┌────────────┐  ┌──────────────────┐   │
│  │  Browser   │  │  PostgreSQL      │   │
│  │            │  │  (port 5432)     │   │
│  └─────┬──────┘  └────────┬─────────┘   │
│        │                   │             │
│        │ http://localhost:3003           │
│        │                   │             │
│  ┌─────▼──────────────────▼─────────┐   │
│  │     Rails Web (Thruster)         │   │
│  │     (port 3003 → 80)             │   │
│  │     + Solid Queue (inline)       │   │
│  └──────────────────────────────────┘   │
│                                          │
└─────────────────────────────────────────┘
```

## Security Notes

- The `.env` file is gitignored and should **never** be committed
- The `config/master.key` file contains sensitive credentials
- For local-only use, the default setup is sufficient
- If exposing to network, configure proper authentication
- Keep your Docker images updated regularly

## Need Help?

- Check the [main README](../../README.md) for application features
- Review [development.md](development.md) for local development setup
- Check Docker logs: `docker-compose logs`
- Ensure all services are running: `docker-compose ps`
