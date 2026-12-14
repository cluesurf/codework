# Toolchain configuration for cross-compiling to x86_64-linux or aarch64-macos
cmake_minimum_required(VERSION 3.25)
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR x86_64)
set(CMAKE_C_COMPILER clang)
set(CMAKE_C_COMPILER_TARGET x86_64-linux-gnu)

project(hello LANGUAGES C)
add_executable(hello hello.c)
