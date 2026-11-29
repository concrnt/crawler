FROM golang:1.27 AS builder
WORKDIR /work

ARG VERSION

COPY ./go.mod ./go.sum ./
RUN go mod download && go mod verify

COPY ./ ./
RUN VERSION=${VERSION:-unknown} \
    CGO_ENABLED=0 go build -ldflags "-s -w -X main.version=${VERSION}" -o concrnt-crawler .

FROM gcr.io/distroless/static-debian13

COPY --from=builder /work/concrnt-crawler /usr/local/bin/concrnt-crawler

CMD ["concrnt-crawler"]
