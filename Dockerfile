FROM golang:1.23-alpine AS builder

ARG ACMEDNS_VERSION=v1.0

RUN apk add --no-cache git

WORKDIR /src
RUN git clone --branch ${ACMEDNS_VERSION} --depth 1 https://github.com/joohoi/acme-dns.git .
RUN go build -o acme-dns .

FROM alpine:3.21

WORKDIR /app
COPY --from=builder /src/acme-dns /usr/local/bin/acme-dns

# Create config directory
RUN mkdir -p /etc/acme-dns

EXPOSE 53 80

ENTRYPOINT ["/usr/local/bin/acme-dns"]

