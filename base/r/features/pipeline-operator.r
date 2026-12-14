capitalize_words <- function(words) {
  paste0(toupper(substr(words, 1L, 1L)), tolower(substring(words, 2L)))
}

normalize_name <- function(text) {
  text |>
    trimws() |>
    strsplit("\\s+") |>
    unlist() |>
    capitalize_words() |>
    paste(collapse = " ")
}

print(" ada lovelace " |> normalize_name())
