VERSION ?= dev
PKG = github.com/francois-mugorozi/go-tracewell/internal/version
LDFLAGS = -X $(PKG).Version=$(VERSION)
RELEASE_LDFLAGS = -s -w $(LDFLAGS)

.PHONY: build test lint cross

build:
	go build -ldflags "$(LDFLAGS)" -o bin/tracewell ./cmd/tracewell

test:
	go test ./...

lint:
	golangci-lint run ./...


cross:
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -trimpath -ldflags "$(RELEASE_LDFLAGS)" -o bin/tracewell-linux-amd64 ./cmd/tracewell
	CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -trimpath -ldflags "$(RELEASE_LDFLAGS)" -o bin/tracewell-linux-arm64 ./cmd/tracewell
	CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -trimpath -ldflags "$(RELEASE_LDFLAGS)" -o bin/tracewell-darwin-arm64 ./cmd/tracewell
	CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build -trimpath -ldflags "$(RELEASE_LDFLAGS)" -o bin/tracewell-windows-amd64.exe ./cmd/tracewell
