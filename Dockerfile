FROM golang:1.22-alpine AS builder
WORKDIR /app
COPY server.go .
RUN CGO_ENABLED=0 GOOS=linux go build -o server server.go

FROM alpine:latest
WORKDIR /app
COPY --from=builder /app/server .
ENV PORT=3000
EXPOSE 3000
CMD ["./server"]
