# Package namespaces qualify symbols with pkg::name (such as base::paste);
# standalone scripts also isolate namespaces in environments.
csv <- local({
  format <- function(values) base::paste(values, collapse = ",")
  environment()
})

tsv <- local({
  format <- function(values) base::paste(values, collapse = "\t")
  environment()
})

main <- function() {
  print(csv$format(c("a", "b")))
  print(tsv$format(c("a", "b")))
}

main()
