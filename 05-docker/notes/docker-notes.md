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
