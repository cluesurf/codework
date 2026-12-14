add_ten_locally <- function(amount) {
  amount <- amount + 10L
  amount
}

price <- 50L
updated <- add_ten_locally(price)
print(c(returned = updated, caller_price = price))

zero_price <- 0L
print(c(returned = add_ten_locally(zero_price), caller_price = zero_price))
