# hello-cpp

A minimal C++20 "Hello, world!" laid out the way a real project is: a library, a thin
executable, a test binary registered with CTest, warnings on, formatter/linter config,
CI, and tagged releases with binaries attached.

## Requirements

- CMake ≥ 3.20, a C++20 compiler (GCC or Clang), `make`
- `clang-format` and `clang-tidy` for `make format` / `make lint`
- `gh` (authenticated) for `make release`

## Usage

```sh
make              # configure + build (Debug)
make help         # list all targets
make test         # build + run tests via CTest
make run          # build + run the binary
make install      # build + cmake --install into PREFIX (default /usr/local)
make release      # build Release, package and publish the GitHub release for TAG
make format       # clang-format in place
make lint         # clang-tidy using compile_commands.json
make clean        # remove build directories and dist/
```

Overridable variables: `BUILD_TYPE=Release`, `BUILD_DIR=build-x`, `PREFIX=$HOME/.local`,
`TAG=v1.2.3`.

Binary usage: `./build/hello [name]` (prints `Hello, world!` by default).

## Layout

```
CMakeLists.txt          library hello_lib + executable hello + CTest target
Makefile                thin wrapper over the CMake commands above
include/hello/hello.hpp public header
src/hello.cpp           greeting() implementation
src/main.cpp            thin CLI entry point
tests/test_hello.cpp    dependency-free assertions registered with CTest
docs/                   lecture transcript (markdown + mp3) walking through the layout
.clang-format           Google style, 100 columns
.clang-tidy             bugprone, analyzer, cppcoreguidelines, modernize, performance, readability
.github/workflows/ci.yml CI matrix + tagged release publishing
```

The logic lives in `hello_lib` so the test binary can link it; `main` only parses the
command line and prints.

## CI and releases

On pushes to `master` and on pull requests, `ci.yml` builds and tests the matrix
`{g++, clang++} × {Debug, Release}`.

Pushing a `v*` tag runs the `release` job: builds Release on `ubuntu-latest`, tests,
strips `build/hello` to `hello-<tag>-linux-x86_64`, generates `checksums.txt`, and
publishes them as a GitHub release using the repository's `GITHUB_TOKEN`.

```sh
git tag -a v0.1.0 -m "v0.1.0"
git push origin v0.1.0
```

`make release` does the same packaging locally and uploads via `gh` using the tag
named by `TAG` (default `v<version from CMakeLists.txt>`), without creating the git tag.

## License

MIT — see [LICENSE](LICENSE).
