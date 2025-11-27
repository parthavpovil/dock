# dock

Small Go web server using Gin. This repository contains a `dockerfile` for building a Docker image.

## Build locally (native Go)

Requirements: Go 1.25+ installed and `GOPATH`/environment set as usual.

Build and run:

```bash
# download deps (optional, go will do this automatically during build)
go mod download

# build a binary named 'server'
go build -o server .

# run locally
./server
```

The server listens on port 8080 by default (Gin's `r.Run()`), so access http://localhost:8080/greet

## Build with Docker

Note: the repository's Dockerfile is named `dockerfile` (lowercase). Use `-f` to target it explicitly.

```bash
# build the image (tag it as 'dock:latest')
docker build -t dock:latest -f dockerfile .

# run the container, mapping port 8080
docker run --rm -p 8080:8080 dock:latest
```

Then visit http://localhost:8080/greet

## Notes

- The Dockerfile uses a multi-stage build: `golang:1.25-bookworm` to compile and `debian:bookworm-slim` for the runtime image.
- If you want a smaller binary, consider building with `CGO_ENABLED=0` and/or using `golang:1.25-alpine` or a `scratch` final image (may need musl support and static linking).
- If you rename `dockerfile` to `Dockerfile` you can omit the `-f` flag when running `docker build`.
