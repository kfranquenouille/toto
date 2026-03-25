# Hello World Web App (Go)

A simple "Hello World" web application written in Go, designed to be containerized and deployed to Google Cloud Run.

## Local Development

If you have Go installed:

```bash
go run main.go
```

The server will be available at [http://localhost:8080](http://localhost:8080).

## Docker Build & Run

To build the image:

```bash
docker build -t hello-world-go .
```

To run the container:

```bash
docker run -p 8080:8080 hello-world-go
```
