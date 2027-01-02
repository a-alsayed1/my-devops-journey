# Docker notes

## Containers

- **Container:** an app packed with everything it needs to run
- Without Docker, I had to install Flask on my Mac before my app would run. With Docker, it comes inside the container.

**Benefits**

- **Isolated:** each app is separate, so they don't clash
- **Consistent:** runs the same on any computer, which fixes "it works on my machine"
- **Efficient:** shares the host's operating system, so it's light and starts quickly
- **Easy to share:** the whole team can use the same image

## Docker

- **Docker:** a tool for making, running and managing containers
- **Docker Engine:** creates and runs containers
- **Docker Hub:** a website for finding and sharing images
- **Docker Compose:** runs several containers together

## Dockerfile, image and container

- **Dockerfile:** a file with the instructions for building an image
- **Image:** the finished package. It doesn't change once it's built.
- **Container:** an image that's running
- To change something: fix the files, build again, run again

## VMs and containers

| | VM | Container |
|---|---|---|
| Run by | Hypervisor | Docker Engine |
| Operating system | Has its own | Shares the host's |
| Starts in | Minutes | Seconds |
| Size | Bigger | Smaller |
| Isolation | Stronger | Good, but weaker |

- Use a container for most apps
- Use a VM for stronger separation or a different operating system

## Dockerfile instructions

| Instruction | What it does |
|---|---|
| `FROM` | Sets the base image to use |
| `WORKDIR` | Sets the working folder for the instructions after it |
| `COPY` | Copies files from my computer into the image |
| `RUN` | Runs a command while the image is being built, such as installing Flask |
| `EXPOSE` | Says which port the app uses, but doesn't open it |
| `CMD` | The command that runs when the container starts |

- `RUN` happens while building. `CMD` happens when the container starts.
- **Layers:** each instruction is saved as a layer. Docker reuses the ones that haven't changed, so rebuilding is quicker.

## Commands

| Command | What it does |
|---|---|
| `docker --version` | Checks Docker is installed |
| `docker run hello-world` | Runs a test container |
| `docker ps` | Shows running containers |
| `docker ps -a` | Shows all containers, including stopped ones |
| `docker build -t hello-flask .` | Builds an image from the Dockerfile in this folder and names it |
| `docker run -p 5002:5002 hello-flask` | Runs the image as a container |
| `docker run -d -p 5002:5002 hello-flask` | The same, but in the background |
| `docker stop <ID or name>` | Stops a running container |

- `-t` names the image
- `-d` runs the container in the background
- `-p 5002:5002` connects a port on my Mac (first) to a port in the container (second)

## Running my Flask app without Docker

- **Flask:** a Python tool for making web pages
- **localhost** (`127.0.0.1`): this computer
- **200:** page found. **404:** page not found.
- `Ctrl+C` stops an app running in the terminal

## My first Dockerfile

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY . .
RUN pip install flask
EXPOSE 5002
CMD ["python", "app.py"]
```

It packs my Flask website with everything it needs, so it can run on any computer that has Docker.

## Docker networking

- Lets containers talk to each other
- **Bridge:** the default. Containers can talk, but are separate from my Mac.
- **Host:** uses the computer's own network directly
- **None:** no network at all
- On a network I've made myself, containers find each other **by name**

| Command | What it does |
|---|---|
| `docker network create my-custom-network` | Makes a network |
| `docker network ls` | Lists networks |
| `docker run --name mydb --network my-custom-network ...` | Names a container and puts it on that network |
| `docker run -e NAME=value ...` | Passes in a setting, such as a password |

## Fixing problems

- `docker logs <name>` shows what a container has been saying, including errors
- **500:** the website itself has a problem, so check the logs
- **Unknown server host 'mydb':** nothing with that name is running on the network, or the names don't match

## Docker Compose

- Runs several containers from one file, `docker-compose.yml`
- Run it from the folder the file is in
- Makes the network for me
- The service name in the file must match the name in my code
- `build: .` makes the image from my Dockerfile. `image:` uses a ready-made one.
- `depends_on` sets which one starts first
- Spacing matters in YAML: use two spaces, not tabs

| Command | What it does |
|---|---|
| `docker compose up -d` | Starts everything in the background |
| `docker compose up -d --build` | The same, but builds my image again first |
| `docker compose ps` | Shows what's running |
| `docker compose logs web` | Shows the logs for one service |
| `docker compose down` | Stops and removes everything |

## Registries

- **Registry:** where images are stored online
- **Push** sends an image up. **Pull** brings it down.
- **Docker Hub:** public, so anyone can download from it
- **Amazon ECR:** Amazon's registry. Mine was private, so you have to log in first.
- **Tag:** the version label on an image, such as `v1`

| Command | What it does |
|---|---|
| `docker login` | Logs in to Docker Hub |
| `docker tag old-name new-name:v1` | Gives an image another name. It doesn't make a second copy. |
| `docker push username/flask-mysql:v1` | Uploads it |
| `docker pull username/flask-mysql:v1` | Downloads it |

- For ECR, the image name starts with the registry address. AWS shows the exact commands under **View push commands**.
- If two containers can't find each other, check they're on the same network

## Tidying up

| Command | What it does |
|---|---|
| `docker images` | Lists images and their sizes |
| `docker inspect <ID>` | Shows all the details of an image or container |
| `docker rm <name>` | Deletes a stopped container |
| `docker rm -f <name>` | Deletes a container even if it's running |
| `docker rmi <image>` | Deletes an image |
| `docker system prune` | Deletes stopped containers, unused networks, unnamed images and unused build cache |

- `rm` is for containers, `rmi` is for images
- Order: stop the container, delete it, then delete the image

## Multi-stage builds

- Two `FROM` lines in one Dockerfile
- **Stage 1** installs the heavy tools and builds everything
- **Stage 2** starts clean and copies over only what the app needs
- `AS build` names the first stage, and `COPY --from=build` takes files from it
- Smaller images are quicker to push, pull and deploy

| My Flask and MySQL image | Size on disk |
|---|---|
| Original | 674 MB |
| Multi-stage | 263 MB |

## Container orchestration

- Automatically running, fixing and scaling lots of containers across many servers
- **Kubernetes:** the most widely used tool
- **Docker Swarm:** Docker's own, simpler version
- **Scaling:** running more or fewer copies to match how busy it is
- **High availability:** the app stays up even when part of it fails

## Volumes

- Containers are **ephemeral** (temporary), so their data goes when they're deleted
- A **volume** is **persistent**: it's kept outside the container, so the data stays
- `redis-data:/data` means storage called `redis-data`, plugged into the `/data` folder in the container

| Command | What it does |
|---|---|
| `docker volume ls` | Lists volumes |
| `docker compose down` | Deletes the containers but keeps the volume |
| `docker compose down -v` | Deletes the volume as well |

## Environment variables

- Settings kept outside the code, so the code doesn't have to change
- `os.getenv('REDIS_HOST', 'redis')` looks for the setting, and uses `redis` if there isn't one
- Real passwords go in a `.env` file that's listed in `.gitignore`

## Load balancing

- Only one container can use a port on my Mac, so three copies all asking for 5002 clash
- `ports` opens a port to my Mac. `expose` only notes the port that other containers use.
- **Load balancer:** sits in front and shares visitors between the copies. I used NGINX.
- **Round robin:** the copies take turns
- `docker compose up -d --build --scale web=3` starts three copies of `web`
- After changing the code or the Dockerfile, use `--build`, or the old version may run
