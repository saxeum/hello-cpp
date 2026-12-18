#include "hello/hello.hpp"

#include <cstdlib>
#include <iostream>
#include <string_view>

int main() {
  int failures = 0;
  const auto expect_eq = [&failures](std::string_view actual, std::string_view expected,
                                     std::string_view what) {
    if (actual != expected) {
      std::cerr << "FAIL " << what << ": expected '" << expected << "', got '" << actual << "'\n";
      ++failures;
    }
  };

  expect_eq(hello::greeting(), "Hello, world!", "default greeting");
  expect_eq(hello::greeting("Ada"), "Hello, Ada!", "named greeting");
  expect_eq(hello::version, "0.1.0", "version");

  if (failures == 0) {
    std::cout << "all tests passed\n";
  }
  return failures == 0 ? EXIT_SUCCESS : EXIT_FAILURE;
}
