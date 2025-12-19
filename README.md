
# TensorFlow Docker Setup


## Building the Docker Image

For Docker CE (official Docker), use:

```bash
docker compose build
```


## Starting the Container

To start the container after building the image, run:

```bash
docker compose up -d
```

This will launch JupyterLab, which you can access at http://localhost:8888.


## Logging Into the Running Container

To open a shell inside the running container, use:

```bash
docker compose exec <service_name> /bin/bash

docker compose exec tensorflow /bin/bash
```

Replace `<service_name>` with the name of your service (e.g., `tensorflow`).

## Get logs

```bash
docker compose logs tensorflow
```

## Notes
- Docker Compose automatically reads the Dockerfile in the build context directory specified by `build:` in `docker-compose.yml`.
- You can build the image first and start the container later.
