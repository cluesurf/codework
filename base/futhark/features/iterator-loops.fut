-- Futhark arrays are rectangular, so variable-length words are indexed as
-- (offset, length) spans over a contiguous UTF-8 byte buffer.
def total_chars [n] (spans: [n](i64, i64)) : i64 =
  loop total = 0i64 for (_, word_length) in spans do
    total + word_length

entry main : (i64, i64) =
  let _words_buffer = "antbearcat"
  let spans = [(0i64, 3i64), (3i64, 4i64), (7i64, 3i64)]
  let empty : [0](i64, i64) = []
  in (total_chars spans, total_chars empty)
