# Compile R-callable C++ directly to native machine code via Rcpp,
# or build a standalone native executable linking libR via RInside:
#   g++ -O2 hello.cpp $(R CMD config --cppflags) $(R CMD config --ldflags) -o hello
library(Rcpp)

cppFunction('
  std::string hello_ada() {
    return "Hello, Ada!";
  }
')

cat(hello_ada(), "\n", sep = "")
