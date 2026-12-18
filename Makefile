BUILD_DIR ?= build
BUILD_TYPE ?= Debug
PREFIX ?= /usr/local
TAG ?= v$(shell awk '/^project/{print $$3}' CMakeLists.txt)
CMAKE ?= cmake
CTEST ?= ctest

.DEFAULT_GOAL := help

.PHONY: help all configure build test run install release format lint clean

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo
	@echo "Targets:"
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*?##/ {printf "  %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

all: build ## Build the project (alias for build)

configure: ## Configure the CMake build directory
	$(CMAKE) -S . -B $(BUILD_DIR) -DCMAKE_BUILD_TYPE=$(BUILD_TYPE) \
		-DCMAKE_EXPORT_COMPILE_COMMANDS=ON

build: configure ## Configure and build the project
	$(CMAKE) --build $(BUILD_DIR) --parallel

test: build ## Build and run the test suite
	$(CTEST) --test-dir $(BUILD_DIR) --output-on-failure

run: build ## Build and run the executable
	./$(BUILD_DIR)/hello

install: build ## Install the binary under PREFIX (default /usr/local)
	$(CMAKE) --install $(BUILD_DIR) --prefix $(PREFIX)

release: ## Build Release, package and publish GitHub release for TAG (default v<version>)
	$(CMAKE) -S . -B build-release -DCMAKE_BUILD_TYPE=Release
	$(CMAKE) --build build-release --parallel
	$(CTEST) --test-dir build-release --output-on-failure
	mkdir -p dist
	cp build-release/hello dist/hello-$(TAG)-linux-x86_64
	strip dist/hello-$(TAG)-linux-x86_64
	(cd dist && sha256sum hello-* > checksums.txt)
	gh release view $(TAG) >/dev/null 2>&1 || gh release create $(TAG) --title $(TAG) --generate-notes
	gh release upload $(TAG) dist/* --clobber

format: ## Format sources with clang-format
	clang-format -i $(shell git ls-files '*.cpp' '*.hpp' 2>/dev/null || echo src/*.cpp include/hello/*.hpp tests/*.cpp)

lint: configure ## Run clang-tidy over the sources
	clang-tidy -p $(BUILD_DIR) src/*.cpp tests/*.cpp

clean: ## Remove the build directories and dist/
	rm -rf $(BUILD_DIR) build-release dist
