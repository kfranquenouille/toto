# Stage 1: Build the binary
FROM golang:1.21-alpine AS builder

# Install build dependencies
RUN apk add --no-cache git

# Set working directory
WORKDIR /app

# Copy dependency files
COPY go.mod ./

# Download dependencies
RUN go mod download

# Copy source code
COPY main.go ./

# Build the binary with optimizations
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o main .

# Stage 2: Create final lightweight image
FROM alpine:latest

# Set working directory
WORKDIR /

# Copy the binary from the builder stage
COPY --from=builder /app/main /main

# Expose the application port
EXPOSE 8080

# Command to run the application
ENTRYPOINT ["/main"]
