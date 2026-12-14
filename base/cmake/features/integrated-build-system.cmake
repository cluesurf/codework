cmake_minimum_required(VERSION 3.25)
project(greet_cli LANGUAGES CXX)

add_executable(greet-cli src/main.cpp)
target_compile_features(greet-cli PRIVATE cxx_std_20)
# Build with: cmake -B build && cmake --build build --target greet-cli
