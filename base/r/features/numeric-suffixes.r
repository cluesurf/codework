# Base R supports L (32-bit signed integer) and i (imaginary) literal suffixes.
small <- 255L
wide <- 1000L
ratio <- 0.5
imaginary <- 2i

print(c(
  small = typeof(small),
  wide = typeof(wide),
  ratio = typeof(ratio),
  imaginary = typeof(imaginary)
))
