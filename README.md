# go-template-200micron

A Go cross-compilation template project for the 200micron SBC. This template provides a basic Go application setup with build configurations for both local development and `armv5te` targets.

## Prerequisites

- [Go](https://golang.org/dl/) (stable toolchain)
- [just](https://github.com/casey/just) - A command runner (install via `cargo install just`)

## Setup

Run the setup command to fetch dependencies and install the ARM target:

```bash
just setup
```

## Building

To build for the ARM target (e.g., for embedded devices):

```bash
just build
```

To build for your local machine:

```bash
just build-local
```

These create build exeutables in the build/* folder.

To remove all build artifacts:

```bash
just clean
```

## Project Structure

```
.
├── src/
│   └── main.go          # Main application entry point
├── build/               # Build output directory (created during build)
├── go.mod               # Go module dependencies
├── go.sum               # Go module checksums
├── justfile             # Build automation recipes
├── .gitignore           # Git ignore rules
└── README.md            # This file
```

The main application code is located in `src/main.go`. Modify this file to implement your application logic.
