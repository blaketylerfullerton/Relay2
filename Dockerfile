# syntax=docker/dockerfile:1

FROM golang:1.26-alpine AS builder

WORKDIR /src

COPY go.mod ./
COPY . .

ARG VERSION=dev
RUN CGO_ENABLED=0 go build \
    -ldflags "-s -w -X relay/internal/cli.Version=${VERSION}" \
    -o /relay .

FROM alpine:3.21

RUN apk add --no-cache ca-certificates

COPY --from=builder /relay /usr/local/bin/relay

EXPOSE 7777

ENTRYPOINT ["relay"]
CMD ["controller"]
