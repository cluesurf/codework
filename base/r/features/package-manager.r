# DESCRIPTION:
# Package: hello.demo
# Version: 0.1.0
# Title: Minimal Demo Package
# Description: Demonstrates an R package manifest.
# License: MIT
#
# Build and install with R's built-in package tools:
#   R CMD build .
#   R CMD INSTALL hello.demo_0.1.0.tar.gz

hello_demo <- function() {
  "hello-demo"
}

print(hello_demo())
