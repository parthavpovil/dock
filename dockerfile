FROM golang:1.25-bookworm AS builder

WORKDIR /app

COPY go.mod .

RUN go mod download

COPY . .



RUN go build -o server .


FROM debian:bookworm-slim

WORKDIR /app

COPY --from=builder /app/server .

EXPOSE 8080

CMD ["./server"]
