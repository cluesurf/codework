OPENQASM 3.0;
include "stdgates.inc";

// Typed subroutine and gate definitions expose hover types and go-to-definition via LSP
def greet(int[32] userId) -> int[32] {
  return userId;
}

int[32] greeted = greet(42);
