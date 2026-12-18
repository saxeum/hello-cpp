cmake_minimum_required(VERSION 3.20)
project(hello_cpp VERSION 0.1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

set(WARNINGS -Wall -Wextra -Wpedantic -Wconversion -Wshadow -Wnon-virtual-dtor)

add_library(hello_lib src/hello.cpp)
target_include_directories(hello_lib PUBLIC include)
target_compile_options(hello_lib PRIVATE ${WARNINGS})

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE hello_lib)
target_compile_options(hello PRIVATE ${WARNINGS})

include(CTest)
if(BUILD_TESTING)
  add_executable(hello_tests tests/test_hello.cpp)
  target_link_libraries(hello_tests PRIVATE hello_lib)
  target_compile_options(hello_tests PRIVATE ${WARNINGS})
  add_test(NAME hello_tests COMMAND hello_tests)
endif()

install(TARGETS hello RUNTIME DESTINATION bin)
