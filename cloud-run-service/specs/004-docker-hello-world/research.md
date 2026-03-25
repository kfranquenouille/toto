# Research: Docker Hello World App (Go)

**Feature**: 004-docker-hello-world
**Date**: February 26, 2026

## Decisions

### Decision 1: Language & Framework
- **Chosen**: Pure Go (Standard Library `net/http`).
- **Rationale**: Minimal dependencies, extremely fast, and perfectly suited for a "Hello World" application. No external framework like Gin or Echo is needed for this scope.
- **Alternatives considered**: Node.js (rejected for larger image size), Python (rejected for slower startup).

### Decision 2: Docker Image Strategy
- **Chosen**: Multi-stage build with `golang:alpine` for building and `scratch` or `alpine` for execution.
- **Rationale**: Reduces the final image size to just a few MBs and improves security by removing unnecessary build tools and shells from the production image.
- **Alternatives considered**: Single-stage build (rejected for large image size).

### Decision 3: Port Configuration
- **Chosen**: Fixed port 8080.
- **Rationale**: Aligns with Google Cloud Run defaults and the user's choice.

## Implementation Details

### Go Web Server (Snippet)
```go
package main

import (
    "fmt"
    "net/http"
)

func main() {
    http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
        fmt.Fprintf(w, "Hello World")
    })
    http.ListenAndServe(":8080", nil)
}
```

### Dockerfile (Snippet)
```dockerfile
FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o main .

FROM alpine:latest
COPY --from=builder /app/main /main
EXPOSE 8080
CMD ["/main"]
```
