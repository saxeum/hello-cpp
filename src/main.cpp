#include "hello/hello.hpp"

#include <iostream>
#include <span>
#include <string_view>

int main(int argc, char** argv) {
  const std::span<char*> args(argv, static_cast<std::size_t>(argc));
  std::string_view name{"world"};
  for (auto* const arg : args.subspan(1)) {
    name = arg;
    break;
  }
  std::cout << hello::greeting(name) << '\n';
  return 0;
}
