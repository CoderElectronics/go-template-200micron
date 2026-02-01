# change this:

exec_name := "go-template"

# basic build, ensure GO is in path or tools won't work later
setup:
    go mod download

build:
    #!/bin/bash
    go mod tidy
    cd src
    CGO_ENABLED=0 GOOS=linux GOARCH=arm GOARM=5 go build -ldflags="-s -w" -trimpath -o ../{{ exec_name }}

build-local:
    #!/bin/bash
    go mod tidy
    cd src
    CGO_ENABLED=0 go build -ldflags="-s -w" -trimpath -o ../{{ exec_name }}

clean:
    rm -rf {{ exec_name }} || true
