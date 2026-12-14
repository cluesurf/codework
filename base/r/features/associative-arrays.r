scores <- c(ada = 95L, lin = 88L, sam = 91L)
scores[["lin"]] <- 92L

lookup_updated_score <- function(name) {
  scores[[name]]
}

print(lookup_updated_score("lin"))
print(lookup_updated_score("ada"))
