# Docker & Docker Compose Complete Guide

A comprehensive reference for Docker and Docker Compose commands with detailed explanations and practical examples.

---

## Table of Contents

1. [Docker Basics](#docker-basics)
2. [Docker Image Management](#docker-image-management)
3. [Docker Container Management](#docker-container-management)
4. [Docker Hub Operations](#docker-hub-operations)
5. [Docker Volumes & Bind Mounts](#docker-volumes--bind-mounts)
6. [Monitoring & Resource Management](#monitoring--resource-management)
7. [Docker Compose](#docker-compose)
8. [Advanced Operations](#advanced-operations)
9. [Practical Examples](#practical-examples)

---

## Docker Basics

### Check Docker Version

```bash
docker --version
# Output: Docker version 24.0.0, build xyz

docker version
# Shows detailed version information for both client and server
```

**Explanation:** Verifies Docker installation and shows the version running on your system.

### Docker System Information

```bash
docker info
```

**Explanation:** Displays system-wide information about Docker, including number of containers, images, storage driver, and more.

---

## Docker Image Management

### Pulling Images from Docker Hub

#### Pull a Specific Image

```bash
docker pull ubuntu
# Pulls the latest Ubuntu image

docker pull ubuntu:20.04
# Pulls Ubuntu 20.04 specifically

docker pull nginx:alpine
# Pulls the Alpine-based Nginx image
```

**Explanation:** Downloads an image from Docker Hub to your local machine. If no tag is specified, it pulls the `latest` tag by default.

#### Pull Someone Else's Image

```bash
docker pull username/image-name:tag
# Example:
docker pull mysql/mysql-server:8.0
```

**Explanation:** Pulls an image from a specific user's repository on Docker Hub.

### Listing Images

```bash
docker images
# or
docker image ls
```

**Output Example:**
```
REPOSITORY          TAG       IMAGE ID       CREATED        SIZE
ubuntu              latest    abc123def456   2 weeks ago    77.8MB
nginx               alpine    def789ghi012   3 weeks ago    23.5MB
```

**Explanation:** Lists all Docker images stored locally on your system.

### Building Images

#### From Dockerfile

```bash
docker build -t my-image-name:v1.0 .
# -t: Tags the image with a name and version
# .: Build context (current directory)

docker build -t my-image-name:latest -f Dockerfile.prod .
# -f: Specifies a different Dockerfile
```

**Explanation:** Builds a Docker image from a Dockerfile in the specified directory.

**Example Dockerfile:**
```dockerfile
FROM ubuntu:20.04
WORKDIR /app
COPY . .
RUN apt-get update && apt-get install -y python3
CMD ["python3", "app.py"]
```

### Removing Images

```bash
docker rmi image-name:tag
# or
docker image rm image-name:tag

# Remove by ID
docker rmi abc123def456

# Force remove
docker rmi -f image-name:tag

# Remove all unused images
docker image prune

# Remove all images
docker image prune -a
```

**Explanation:** Removes Docker images from your local system. Use `-f` to force removal even if containers are using the image.

### Inspecting Images

```bash
docker inspect image-name:tag
# Shows detailed information in JSON format

docker history image-name:tag
# Shows the history of layers in the image
```

**Explanation:** Provides detailed metadata about an image, including layers, environment variables, and configuration.

---

## Docker Container Management

### Running Containers

#### Basic Run Command

```bash
docker run ubuntu
# Runs Ubuntu container and exits immediately

docker run -it ubuntu bash
# -i: Interactive mode (keeps STDIN open)
# -t: Allocates a pseudo-TTY (terminal)
# bash: Command to run inside container
```

**Explanation:** Creates and starts a new container from an image.

#### Run with Name

```bash
docker run --name my-container -it ubuntu bash
# --name: Assigns a custom name to the container
```

#### Run in Detached Mode

```bash
docker run -d nginx
# -d: Runs container in background (detached mode)

docker run -d --name web-server -p 8080:80 nginx
# -p: Maps host port 8080 to container port 80
```

**Explanation:** The `-d` flag runs the container in the background, returning control to your terminal immediately.

#### Run with Environment Variables

```bash
docker run -e MY_VAR=value -e ANOTHER_VAR=123 ubuntu
# -e: Sets environment variables

docker run --env-file .env ubuntu
# --env-file: Loads environment variables from a file
```

#### Run with Auto-Remove

```bash
docker run --rm ubuntu echo "Hello World"
# --rm: Automatically removes the container when it exits
```

**Explanation:** The `--rm` flag is useful for temporary containers that you don't need to keep after execution.

### Listing Containers

```bash
docker ps
# Lists running containers

docker ps -a
# Lists all containers (including stopped ones)

docker ps -q
# Lists only container IDs (useful for scripting)
```

**Output Example:**
```
CONTAINER ID   IMAGE     COMMAND   CREATED        STATUS        PORTS     NAMES
abc123def456   nginx     "nginx"   5 minutes ago  Up 5 minutes  80/tcp    web-server
```

### Starting and Stopping Containers

```bash
# Start a stopped container
docker start container-name
# or
docker start container-id

# Stop a running container
docker stop container-name
# Sends SIGTERM, waits, then SIGKILL if needed

# Force stop (immediate)
docker kill container-name
# Sends SIGKILL immediately

# Restart a container
docker restart container-name
```

**Explanation:** These commands manage the lifecycle of containers without creating new ones.

### Executing Commands in Running Containers

```bash
docker exec -it container-name bash
# Opens an interactive bash shell in a running container

docker exec container-name ls -la /app
# Runs a command in a running container and shows output

docker exec -u root container-name apt-get update
# -u: Specifies the user to run the command as
```

**Explanation:** `exec` allows you to run commands in an already running container without stopping it.

### Viewing Logs

```bash
docker logs container-name
# Shows all logs

docker logs -f container-name
# -f: Follows log output (like tail -f)

docker logs --tail 100 container-name
# Shows last 100 lines

docker logs --since 30m container-name
# Shows logs from last 30 minutes
```

**Explanation:** View the output (stdout/stderr) of a container, useful for debugging.

### Removing Containers

```bash
docker rm container-name
# Removes a stopped container

docker rm -f container-name
# -f: Force removes even if running

docker rm $(docker ps -aq)
# Removes all stopped containers

docker container prune
# Removes all stopped containers (cleaner approach)
```

---

## Docker Hub Operations

### Logging into Docker Hub

```bash
docker login
# Prompts for username and password

docker login -u username -p password
# Login with credentials (not recommended for security)

docker login registry.example.com
# Login to a private registry
```

**Explanation:** Authenticates you with Docker Hub or a private registry to push/pull private images.

### Pushing Images to Docker Hub

#### Step-by-Step Process

**Step 1: Tag Your Image**

```bash
docker tag my-local-image:v1.0 username/my-image:v1.0
# Format: docker tag local-image username/repository:tag

# You can also tag with multiple tags
docker tag my-local-image:v1.0 username/my-image:latest
```

**Explanation:** Tags create an additional reference to an image. Docker Hub requires images to be tagged with your username.

**Step 2: Push to Docker Hub**

```bash
docker push username/my-image:v1.0
# Pushes the specific version

docker push username/my-image:latest
# Pushes the latest version

docker push username/my-image
# Pushes all tags of the image
```

**Explanation:** Uploads your tagged image to Docker Hub, making it available for others to pull.

**Complete Example:**

```bash
# Build your image
docker build -t my-app:1.0 .

# Tag it for Docker Hub
docker tag my-app:1.0 johndoe/my-app:1.0
docker tag my-app:1.0 johndoe/my-app:latest

# Login to Docker Hub
docker login

# Push both tags
docker push johndoe/my-app:1.0
docker push johndoe/my-app:latest
```

### Pulling Your Own Images

```bash
docker pull username/my-image:v1.0
# Pulls your own image from Docker Hub

docker pull username/my-image
# Pulls the latest tag by default
```

**Explanation:** Downloads your previously pushed image from Docker Hub to any machine.

### Logout from Docker Hub

```bash
docker logout
# Logs out from Docker Hub

docker logout registry.example.com
# Logs out from a specific registry
```

---

## Docker Volumes & Bind Mounts

### Understanding Volumes vs Bind Mounts

**Volumes:** Managed by Docker, stored in Docker's storage directory.

**Bind Mounts:** Mount a specific directory from the host into the container.

### Bind Mounts

#### Basic Bind Mount

```bash
docker run -v /host/path:/container/path image-name
# -v: Mounts host directory to container directory

docker run -v $(pwd):/app ubuntu ls -la /app
# $(pwd): Current directory on host mounted to /app in container
```

**Explanation:** Bind mounts link a directory from your host machine directly into the container. Changes are bidirectional.

#### Read-Only Bind Mount

```bash
docker run -v /host/path:/container/path:ro image-name
# :ro makes the mount read-only inside the container
```

**Explanation:** Prevents the container from modifying files on the host system.

#### Swapping Scripts with Bind Mounts (No New Image Needed)

**Scenario:** You have an existing image but want to run a different script without rebuilding.

```bash
# Original image has /app/original-script.sh
# You want to run /home/user/my-script.sh instead

docker run --rm \
  -v /home/user/my-script.sh:/app/script.sh \
  existing-image \
  bash /app/script.sh
```

**Detailed Explanation:**
- `--rm`: Container is removed after execution
- `-v /home/user/my-script.sh:/app/script.sh`: Your local script replaces the one in the container
- `existing-image`: Uses an existing image without modification
- `bash /app/script.sh`: Executes your script

**Complete Example with Output Redirection:**

```bash
# Run container with custom script and save output to host
docker run --rm \
  -v /path/to/multiply.sh:/app/script.sh \
  your-image-name \
  bash /app/script.sh > result.txt
```

**What Happens:**
1. Container starts from `your-image-name`
2. Your local `multiply.sh` is mounted at `/app/script.sh` inside the container
3. The script executes inside the container
4. Output is redirected to `result.txt` on your host machine
5. Container is automatically removed after execution

**Example Script (multiply.sh):**
```bash
#!/bin/bash
echo "Multiplication Table for $1"
for i in {1..10}; do
  echo "$1 x $i = $((1 * i))"
done
```

**Running it:**
```bash
docker run --rm \
  -v $(pwd)/multiply.sh:/app/script.sh \
  ubuntu:20.04 \
  bash /app/script.sh 5 > result.txt

cat result.txt
# Shows multiplication table output
```

#### Multiple Bind Mounts

```bash
docker run \
  -v /host/data:/container/data \
  -v /host/config:/container/config:ro \
  -v /host/logs:/container/logs \
  image-name
```

**Explanation:** You can mount multiple directories simultaneously for different purposes.

### Docker Volumes (Managed Storage)

#### Create a Volume

```bash
docker volume create my-volume
# Creates a named volume managed by Docker
```

#### List Volumes

```bash
docker volume ls
```

#### Inspect Volume

```bash
docker volume inspect my-volume
# Shows detailed information including mount point
```

#### Use Volume in Container

```bash
docker run -v my-volume:/app/data ubuntu
# Mounts the named volume to /app/data

docker run --mount source=my-volume,target=/app/data ubuntu
# Alternative syntax using --mount
```

**Explanation:** Volumes persist data even after containers are removed.

#### Remove Volumes

```bash
docker volume rm my-volume
# Removes a specific volume

docker volume prune
# Removes all unused volumes
```

---

## Monitoring & Resource Management

### Checking Storage Usage

#### Overall Docker Storage

```bash
docker system df
# Shows disk usage by images, containers, and volumes
```

**Output Example:**
```
TYPE            TOTAL     ACTIVE    SIZE      RECLAIMABLE
Images          10        5         2.5GB     1.2GB (48%)
Containers      15        3         500MB     300MB (60%)
Local Volumes   5         2         1GB       500MB (50%)
Build Cache     20        0         800MB     800MB (100%)
```

**Explanation:** Provides a breakdown of disk space used by Docker objects.

#### Detailed Storage Information

```bash
docker system df -v
# Shows detailed breakdown of each object
```

### Checking RAM and CPU Usage

#### Real-Time Container Stats

```bash
docker stats
# Shows real-time stats for all running containers

docker stats container-name
# Shows stats for a specific container

docker stats --no-stream
# Shows stats once without continuous updates
```

**Output Example:**
```
CONTAINER ID   NAME          CPU %     MEM USAGE / LIMIT     MEM %     NET I/O
abc123         web-server    0.50%     50MiB / 2GiB         2.44%     1.5kB / 0B
```

**Explanation:** Displays live resource usage including CPU, memory, network, and disk I/O.

#### Container Resource Inspection

```bash
docker inspect container-name | grep -A 10 Memory
# Shows memory configuration

docker inspect container-name | grep -A 10 Cpu
# Shows CPU configuration
```

### Setting Resource Limits

#### Memory Limits

```bash
docker run -m 512m ubuntu
# Limits container to 512MB of RAM

docker run --memory=1g --memory-swap=2g ubuntu
# Sets memory and swap limits
```

**Explanation:** Prevents containers from consuming all host resources.

#### CPU Limits

```bash
docker run --cpus=1.5 ubuntu
# Limits container to 1.5 CPU cores

docker run --cpu-shares=512 ubuntu
# Sets relative CPU weight (default is 1024)
```

### System Cleanup

```bash
# Remove unused data
docker system prune
# Removes stopped containers, unused networks, dangling images

docker system prune -a
# Also removes unused images (not just dangling)

docker system prune -a --volumes
# Also removes unused volumes

# Clean everything (CAUTION!)
docker system prune -a --volumes -f
# -f: Force, doesn't ask for confirmation
```

**Explanation:** Frees up disk space by removing unused Docker objects.

---

## Exporting and Importing Images

### Export Image to TAR File

```bash
docker save -o my-image.tar image-name:tag
# Saves image to a tar file

docker save image-name:tag > my-image.tar
# Alternative syntax

docker save -o multiple-images.tar image1:tag image2:tag
# Save multiple images to one file
```

**Explanation:** Creates a tarball of the image that can be transferred to another machine or backed up.

**Example:**
```bash
docker save -o nginx-alpine.tar nginx:alpine
# Creates nginx-alpine.tar file (approx 23.5MB)
```

### Import Image from TAR File

```bash
docker load -i my-image.tar
# Loads image from tar file

docker load < my-image.tar
# Alternative syntax
```

**Explanation:** Restores an image from a tar file created with `docker save`.

**Complete Transfer Example:**
```bash
# On Machine A: Export
docker save -o my-app.tar username/my-app:v1.0

# Transfer file to Machine B (using scp, USB, etc.)
scp my-app.tar user@machine-b:/tmp/

# On Machine B: Import
docker load -i /tmp/my-app.tar
docker images | grep my-app
```

### Export Container to TAR File

```bash
docker export container-name > container-filesystem.tar
# Exports container's filesystem

docker export -o container-filesystem.tar container-name
# Alternative syntax
```

**Explanation:** Exports the container's entire filesystem, not including volumes or metadata.

**Difference between `save` and `export`:**
- `docker save`: Preserves image layers and metadata (use for images)
- `docker export`: Creates a flat filesystem snapshot (use for containers)

### Import Container Filesystem as Image

```bash
docker import container-filesystem.tar new-image-name:tag
# Creates a new image from exported container

cat container-filesystem.tar | docker import - new-image-name:tag
# Alternative syntax
```

---

## Docker Compose

### What is Docker Compose?

Docker Compose is a tool for defining and running multi-container Docker applications using a YAML file.

### Basic Commands

#### Start Services

```bash
docker-compose up
# Starts all services defined in docker-compose.yml

docker-compose up -d
# Starts services in detached mode (background)

docker-compose up --build
# Rebuilds images before starting services

docker-compose up service-name
# Starts only a specific service
```

**Explanation:** Creates and starts containers based on the configuration in `docker-compose.yml`.

#### Stop Services

```bash
docker-compose down
# Stops and removes containers, networks

docker-compose down -v
# Also removes volumes

docker-compose down --rmi all
# Also removes all images used by services

docker-compose stop
# Stops containers without removing them
```

#### View Running Services

```bash
docker-compose ps
# Lists containers for the current project

docker-compose ps -a
# Lists all containers including stopped ones
```

#### View Logs

```bash
docker-compose logs
# Shows logs from all services

docker-compose logs -f
# Follows log output

docker-compose logs service-name
# Shows logs for specific service

docker-compose logs --tail=100 service-name
# Shows last 100 lines
```

#### Execute Commands

```bash
docker-compose exec service-name bash
# Opens shell in running service container

docker-compose exec service-name python manage.py migrate
# Runs command in service container
```

#### Build Images

```bash
docker-compose build
# Builds all services

docker-compose build --no-cache
# Builds without using cache

docker-compose build service-name
# Builds specific service
```

#### Restart Services

```bash
docker-compose restart
# Restarts all services

docker-compose restart service-name
# Restarts specific service
```

### Example docker-compose.yml

```yaml
version: '3.8'

services:
  web:
    build: .
    # Or use an image
    # image: nginx:alpine
    ports:
      - "8080:80"
    volumes:
      - ./app:/usr/share/nginx/html
      - ./config:/etc/nginx/conf.d:ro
    environment:
      - NODE_ENV=production
      - API_KEY=your-key-here
    env_file:
      - .env
    depends_on:
      - db
      - redis
    networks:
      - app-network
    restart: unless-stopped
    deploy:
      resources:
        limits:
          cpus: '0.5'
          memory: 512M

  db:
    image: postgres:14
    volumes:
      - db-data:/var/lib/postgresql/data
    environment:
      POSTGRES_PASSWORD: secretpassword
      POSTGRES_USER: myuser
      POSTGRES_DB: mydb
    networks:
      - app-network
    restart: unless-stopped

  redis:
    image: redis:alpine
    networks:
      - app-network
    restart: unless-stopped

volumes:
  db-data:
    driver: local

networks:
  app-network:
    driver: bridge
```

**Explanation of Key Sections:**

- **services:** Defines containers to run
- **build:** Path to Dockerfile or build context
- **image:** Pre-built image to use
- **ports:** Maps host:container ports
- **volumes:** Mounts for data persistence
- **environment:** Environment variables
- **depends_on:** Service startup order
- **networks:** Custom networks for service communication
- **restart:** Restart policy
- **deploy:** Resource limits and constraints

### Advanced Docker Compose

#### Scale Services

```bash
docker-compose up -d --scale web=3
# Runs 3 instances of the web service
```

#### Override Configuration

```bash
docker-compose -f docker-compose.yml -f docker-compose.override.yml up
# Uses multiple compose files

# Common pattern:
# docker-compose.yml - Base configuration
# docker-compose.override.yml - Local development overrides
# docker-compose.prod.yml - Production overrides
```

**Example docker-compose.override.yml:**
```yaml
version: '3.8'

services:
  web:
    build:
      context: .
      dockerfile: Dockerfile.dev
    volumes:
      - ./:/app
    command: npm run dev
```

#### Production Example

```bash
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
```

---

## Advanced Operations

### Copying Files Between Host and Container

```bash
# Copy from host to container
docker cp /host/path/file.txt container-name:/container/path/

# Copy from container to host
docker cp container-name:/container/path/file.txt /host/path/

# Copy entire directory
docker cp /host/directory container-name:/container/path/
```

**Explanation:** Transfers files between host and container without using volumes.

### Committing Changes to New Image

```bash
docker commit container-name new-image-name:tag
# Creates a new image from container's changes

docker commit -m "Added new feature" container-name new-image:v2
# -m: Adds a commit message
```

**Explanation:** Saves the current state of a container as a new image. Not recommended for production; use Dockerfiles instead.

### Port Mapping Examples

```bash
# Map single port
docker run -p 8080:80 nginx
# Host port 8080 -> Container port 80

# Map multiple ports
docker run -p 8080:80 -p 443:443 nginx

# Map to specific interface
docker run -p 127.0.0.1:8080:80 nginx
# Only accessible on localhost

# Map random port
docker run -P nginx
# -P maps all exposed ports to random host ports

# Check port mappings
docker port container-name
```

### Network Management

#### List Networks

```bash
docker network ls
```

#### Create Network

```bash
docker network create my-network
# Creates a bridge network

docker network create --driver bridge my-bridge-network
# Explicitly specify driver
```

#### Connect Container to Network

```bash
docker network connect my-network container-name
# Connects running container to network

docker run --network my-network ubuntu
# Starts container on specific network
```

#### Disconnect from Network

```bash
docker network disconnect my-network container-name
```

#### Inspect Network

```bash
docker network inspect my-network
# Shows network configuration and connected containers
```

#### Remove Network

```bash
docker network rm my-network

docker network prune
# Removes all unused networks
```

---

## Practical Examples

### Example 1: Running Script Without Building Image

**Scenario:** Run a Python script in a container without creating a custom image.

```bash
# Create a simple Python script
cat > calculate.py << 'EOF'
import sys
a = int(sys.argv[1])
b = int(sys.argv[2])
print(f"{a} + {b} = {a + b}")
print(f"{a} * {b} = {a * b}")
EOF

# Run it in Python container
docker run --rm \
  -v $(pwd)/calculate.py:/app/calculate.py \
  python:3.9 \
  python /app/calculate.py 15 7 > calculation_result.txt

# View results
cat calculation_result.txt
```

**Output:**
```
15 + 7 = 22
15 * 7 = 105
```

### Example 2: Development Environment with Live Reload

```bash
# Run Node.js app with live code reloading
docker run -d \
  --name dev-app \
  -v $(pwd):/app \
  -w /app \
  -p 3000:3000 \
  node:16 \
  npm run dev
```

**Explanation:**
- `-v $(pwd):/app`: Mounts current directory to /app
- `-w /app`: Sets working directory
- Changes to local files immediately reflect in the container

### Example 3: Database with Persistent Data

```bash
# Create volume for data persistence
docker volume create postgres-data

# Run PostgreSQL with persistent storage
docker run -d \
  --name my-postgres \
  -e POSTGRES_PASSWORD=mysecretpassword \
  -e POSTGRES_DB=myapp \
  -v postgres-data:/var/lib/postgresql/data \
  -p 5432:5432 \
  postgres:14

# Connect to database
docker exec -it my-postgres psql -U postgres -d myapp
```

### Example 4: Multi-Stage Build Example

**Dockerfile.multistage:**
```dockerfile
# Stage 1: Build
FROM node:16 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Production
FROM node:16-alpine
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package*.json ./
RUN npm install --production
CMD ["node", "dist/index.js"]
```

**Build and run:**
```bash
docker build -f Dockerfile.multistage -t my-app:optimized .
docker run -d -p 3000:3000 my-app:optimized
```

**Explanation:** Multi-stage builds create smaller final images by separating build and runtime environments.

### Example 5: Complete CI/CD Workflow

```bash
# Build
docker build -t myapp:${VERSION} .

# Test
docker run --rm myapp:${VERSION} npm test

# Tag for registry
docker tag myapp:${VERSION} myregistry.com/myapp:${VERSION}
docker tag myapp:${VERSION} myregistry.com/myapp:latest

# Push
docker push myregistry.com/myapp:${VERSION}
docker push myregistry.com/myapp:latest

# Deploy (on production server)
docker pull myregistry.com/myapp:${VERSION}
docker-compose up -d
```

### Example 6: Debugging Running Container

```bash
# View running processes
docker top container-name

# Inspect changes to filesystem
docker diff container-name

# Stream events
docker events --filter container=container-name

# Export container logs to file
docker logs container-name > container-logs.txt 2>&1
```

### Example 7: Backup and Restore Volume

```bash
# Backup volume
docker run --rm \
  -v my-volume:/data \
  -v $(pwd):/backup \
  ubuntu \
  tar czf /backup/volume-backup.tar.gz -C /data .

# Restore volume
docker run --rm \
  -v my-volume:/data \
  -v $(pwd):/backup \
  ubuntu \
  tar xzf /backup/volume-backup.tar.gz -C /data
```

---

## Quick Reference Cheatsheet

### Most Used Commands

```bash
# Images
docker pull <image>
docker build -t <name:tag> .
docker images
docker rmi <image>

# Containers
docker run -d --name <name> <image>
docker ps -a
docker start/stop/restart <container>
docker rm <container>
docker logs -f <container>
docker exec -it <container> bash

# Docker Hub
docker login
docker tag <image> <username>/<repo>:<tag>
docker push <username>/<repo>:<tag>
docker pull <username>/<repo>:<tag>

# Export/Import
docker save -o <file.tar> <image>
docker load -i <file.tar>

# Cleanup
docker system prune -a
docker volume prune

# Monitoring
docker stats
docker system df

# Docker Compose
docker-compose up -d
docker-compose down
docker-compose logs -f
docker-compose exec <service> bash
```

---

## Common Flags Summary

| Flag | Description | Example |
|------|-------------|---------|
| `-d` | Detached mode (background) | `docker run -d nginx` |
| `-it` | Interactive with TTY | `docker run -it ubuntu bash` |
| `-p` | Port mapping | `docker run -p 8080:80 nginx` |
| `-v` | Volume/bind mount | `docker run -v /host:/container nginx` |
| `-e` | Environment variable | `docker run -e VAR=value nginx` |
| `--name` | Container name | `docker run --name web nginx` |
| `--rm` | Auto-remove on exit | `docker run --rm ubuntu echo hi` |
| `-m` | Memory limit | `docker run -m 512m nginx` |
| `--cpus` | CPU limit | `docker run --cpus 1.5 nginx` |
| `--network` | Specify network | `docker run --network my-net nginx` |

---

## Troubleshooting Tips

### Container Won't Start

```bash
# Check logs
docker logs container-name

# Inspect container configuration
docker inspect container-name

# Try running in foreground
docker run -it image-name bash
```

### Port Already in Use

```bash
# Find process using port
lsof -i :8080  # On macOS/Linux
netstat -ano | findstr :8080  # On Windows

# Use different port
docker run -p 8081:80 nginx
```

### Out of Disk Space

```bash
# Check usage
docker system df

# Clean up
docker system prune -a --volumes
```

### Permission Denied

```bash
# Add user to docker group (Linux)
sudo usermod -aG docker $USER
# Log out and back in

# Or run with sudo
sudo docker run ubuntu
```

---

## Best Practices

1. **Use .dockerignore** to exclude unnecessary files from build context
2. **Use specific image tags** instead of `latest` for reproducibility
3. **Minimize layers** in Dockerfiles by combining RUN commands
4. **Use multi-stage builds** to reduce final image size
5. **Don't run containers as root** - use USER directive
6. **Scan images for vulnerabilities** regularly
7. **Use environment variables** for configuration
8. **Always clean up** unused images and containers
9. **Use docker-compose** for multi-container applications
10. **Document** your Dockerfiles and compose files

---

## Additional Resources

- [Docker Official Documentation](https://docs.docker.com/)
- [Docker Hub](https://hub.docker.com/)
- [Dockerfile Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)

---

**Last Updated:** February 2026

**Version:** 1.0

Feel free to contribute or suggest improvements!