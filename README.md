# hello-cpp

A minimal C++20 "Hello, world!" laid out the way a real project is: a library, a thin
executable, a test binary registered with CTest, warnings on, and formatter/linter config.

```sh
make        # configure + build (Debug)
make test   # build + run tests via CTest
make run    # build + run the binary
make install # build + cmake --install into PREFIX (default /usr/local)
make release # build Release, package + publish GitHub release for TAG (default v<version>)
make lint   # clang-tidy over sources using compile_commands.json
make format # clang-format in place
make clean  # remove build/
```

Release build: `make BUILD_TYPE=Release`.

Binary usage: `./build/hello [name]`.
