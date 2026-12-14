new_account <- function(kind) {
  structure(list(kind = kind), class = c(kind, "account"))
}

fee <- function(account) UseMethod("fee")
fee.account <- function(account) 5L
fee.savings <- function(account) 0L

savings <- new_account("savings")
checking <- new_account("checking")

print(fee(savings))
print(fee(checking))
