#pragma once

#include <string>
#include <string_view>

namespace hello {

/// Project version, kept in sync with CMakeLists.txt by the test suite.
inline constexpr std::string_view version{"0.1.0"};

/// Returns the greeting for the given name (defaults to "world").
[[nodiscard]] std::string greeting(std::string_view name = "world");

}  // namespace hello
