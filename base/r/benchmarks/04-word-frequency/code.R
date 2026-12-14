word_frequencies <- function(raw_bytes, top_n) {
  if (length(raw_bytes) == 0L) {
    return(list(words = character(0), counts = integer(0), total = 0L, unique = 0L))
  }

  ints <- as.integer(raw_bytes)

  upper <- ints >= 65L & ints <= 90L
  ints[upper] <- ints[upper] + 32L

  non_letter <- ints < 97L | ints > 122L
  ints[non_letter] <- 32L

  ascii_text <- rawToChar(as.raw(ints))
  words <- strsplit(ascii_text, " +", perl = TRUE)[[1L]]
  words <- words[nzchar(words)]

  total_words <- length(words)
  if (total_words == 0L) {
    return(list(words = character(0), counts = integer(0), total = 0L, unique = 0L))
  }

  uniq <- unique(words)
  counts <- tabulate(match(words, uniq))
  ord <- order(-counts, uniq, method = "radix")

  out_count <- min(top_n, length(ord))
  if (out_count > 0L) {
    idx <- ord[seq_len(out_count)]
    list(words = uniq[idx], counts = counts[idx], total = total_words, unique = length(uniq))
  } else {
    list(words = character(0), counts = integer(0), total = total_words, unique = length(uniq))
  }
}
