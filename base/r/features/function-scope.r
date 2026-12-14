pick_label <- function(flag) {
  if (flag) {
    label <- "ready"
  }
  if (exists("label", inherits = FALSE)) {
    label
  } else {
    NULL
  }
}

print(pick_label(TRUE))
print(pick_label(FALSE))
