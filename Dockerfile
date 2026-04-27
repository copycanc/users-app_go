FROM golang:1.26 AS build

WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -ldflags="-s -w -extldflags=-static" \
    -o user_app .

FROM alpine:3.23.2

RUN apk add --no-cache ca-certificates && \
    update-ca-certificates && \
    adduser -D -u 1000 userapp

USER userapp
WORKDIR /app

COPY --from=build --chown=userapp:userapp /app/user_app .

EXPOSE 8080

CMD ["./user_app"]