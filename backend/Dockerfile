FROM golang:1.25.5-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o main ./main.go

FROM alpine:3.21
RUN apk add --no-cache ca-certificates tzdata
WORKDIR /app
COPY --from=builder /app/main ./main
COPY --from=builder /app/config ./config
COPY --from=builder /app/migration ./migration
RUN mkdir -p ./uploads/pdf
EXPOSE 8080
CMD ["./main"]
