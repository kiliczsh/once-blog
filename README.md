# Once Blog

A blog you own forever.

![Once Blog](onceblog.png)

## Running with Docker

```bash
echo "SECRET_KEY_BASE=$(openssl rand -hex 64)" > .env
docker compose up
```

Open http://localhost:3000.
