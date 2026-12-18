#include "hello/hello.hpp"

namespace hello {

std::string greeting(std::string_view name) { return "Hello, " + std::string{name} + "!"; }

}  // namespace hello
