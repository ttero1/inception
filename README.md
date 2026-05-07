# Inception

A Docker Compose project that provisions a small self-hosted web stack with:

- **NGINX** (TLS termination on port `443`)
- **WordPress** (PHP-FPM)
- **MariaDB** (database backend)

The services are built from custom Dockerfiles under `srcs/requirements` and connected through a dedicated Docker network.

## Project structure

- `Makefile` – convenience commands for building and running the stack.
- `srcs/docker-compose.yml` – service, network, and volume definitions.
- `srcs/requirements/nginx/` – NGINX image and startup script.
- `srcs/requirements/wordpress/` – WordPress/PHP-FPM image and setup script.
- `srcs/requirements/mariadb/` – MariaDB image and initialization script.

## Prerequisites

- Docker
- Docker Compose (or the Docker Compose plugin)
- A `.env` file in `srcs/` with all required variables used by the compose file and setup scripts (database credentials, domain, WordPress settings, etc.)

## Usage

From the repository root:

```bash
make up
```

This will:

1. Create bind-mount directories under `/home/ttero/data/Inception/srcs/...`
2. Build all images
3. Start the stack in detached mode

Other available commands:

```bash
make down      # stop and remove containers
make stop      # stop containers
make start     # start stopped containers
make build     # build images
make rebuild   # down + build + up
make status    # show running containers
```

## Service behavior summary

### NGINX

- Generates a self-signed certificate at container start.
- Listens on HTTPS (`443`) and proxies PHP requests to `wordpress:9000`.
- Shares WordPress files through the `wordpress` volume.

### WordPress

- Installs PHP-FPM and WP-CLI.
- Downloads and configures WordPress at startup.
- Injects database settings into `wp-config.php` from environment variables.
- Installs WordPress core and creates users.
- Installs/activates the Astra theme and Redis cache plugin.

### MariaDB

- Starts MariaDB and initializes database/user from environment variables.
- Applies grants and launches `mysqld` in foreground.

## Notes

- This setup uses bind-mounted host paths configured in `srcs/docker-compose.yml`.
- Certificates are self-signed and intended for development/learning.
- If your environment differs from the hardcoded data directory path, update `Makefile` and `srcs/docker-compose.yml` accordingly.
