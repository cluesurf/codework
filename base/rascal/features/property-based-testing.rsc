module PropertyTests

import List;

// Rascal runs parameterized test bool functions with 100 generated inputs and shrinking
test bool reverseInvolutive(list[int] xs) = reverse(reverse(xs)) == xs;
