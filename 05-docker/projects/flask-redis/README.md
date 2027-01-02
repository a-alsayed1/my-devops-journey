# Visitor counter with Flask, Redis and NGINX

## What I built

A website with an extra page that counts how many times it's been visited. It runs in Docker containers, and was the challenge at the end of CoderCo's Docker module.

![The count page showing 32 visits](images/count-page.png)

I was guided through this step by step. My next goal is to rebuild it on my own using only my notes.

## How it fits together

```
browser → NGINX → one of three Flask containers → Redis
```

| Container | What it does |
|---|---|
| `web` | The Flask website. `/` shows a welcome message and `/count` shows the number of visits. |
| `redis` | Remembers the number |
| `nginx` | Shares visitors between the copies of the website |

## How to run it

You need Docker. From this folder:

```bash
docker compose up -d --build --scale web=3
```

Then open `http://localhost:5002/count` and refresh.

To stop it:

```bash
docker compose down
```

## The extra tasks

- **Keeping the count:** a volume stores the number outside the container, so it's still there after the containers are deleted
- **Settings outside the code:** the website gets the Redis name and port from environment variables
- **Several copies:** three copies of the website run at once, with NGINX in front

The logs show different copies answering. They all use the same Redis, so there's only one count.

![Logs showing web-2 and web-3 both answering visits to the count page](images/load-balancing-logs.png)

## What went wrong

**Spacing in the Compose file.** I had lines too far to the right more than once. In YAML the spaces show what belongs to what, so the service names have to line up.

**The count went back to the start.** Deleting the containers deleted the number too, because it was only kept inside the Redis container. Adding a volume fixed it.

My notes from the lessons are in [docker-notes.md](../../notes/docker-notes.md).
