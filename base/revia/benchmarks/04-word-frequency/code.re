re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// ASCII word frequency counter with deterministic count-desc and ASCII-asc ordering.

unit @word_frequency

type @WordEntry = record {
  word: text.utf8,
  count: int
}

type @FrequencySummary = record {
  entries: list<@WordEntry>,
  total_words: int,
  unique_words: int
}

fn @is_ascii_letter(%b: int) -> bool {
  return (%b >= 65 && %b <= 90) || (%b >= 97 && %b <= 122)
}

fn @lower_ascii(%b: int) -> int {
  if %b >= 65 && %b <= 90 {
    return %b + 32
  }
  return %b
}

fn @entry_before(%a: @WordEntry, %b: @WordEntry) -> bool {
  if %a.count != %b.count {
    return %a.count > %b.count
  }
  return text.compare_ascii(%a.word, %b.word) < 0
}

fn @count_word_frequencies(%data: bytes) -> @FrequencySummary {
  %counts = map.empty()
  %total_words = 0
  %length = bytes.length(%data)
  %i = 0

  loop while %i < %length {
    loop while %i < %length && !@is_ascii_letter(bytes.at(%data, %i)) {
      %i = %i + 1
    }
    if %i >= %length {
      break
    }
    %word_bytes = bytes.empty()
    loop while %i < %length && @is_ascii_letter(bytes.at(%data, %i)) {
      %word_bytes = bytes.push(%word_bytes, @lower_ascii(bytes.at(%data, %i)))
      %i = %i + 1
    }
    %word = text.from_ascii(%word_bytes)
    %total_words = %total_words + 1
    %prev = match map.get(%counts, %word) {
      ok(%n) => %n
      err(_) => 0
    }
    %counts = map.set(%counts, %word, %prev + 1)
  }

  %entries = list.empty()
  for %pair in map.entries(%counts) {
    %entries = list.push(%entries, @WordEntry { word: %pair.key, count: %pair.value })
  }

  // Deterministic insertion sort by count descending then ASCII word ascending.
  %idx = 1
  %unique_words = list.length(%entries)
  loop while %idx < %unique_words {
    %key = list.get(%entries, %idx)
    %j = %idx
    loop while %j > 0 && @entry_before(%key, list.get(%entries, %j - 1)) {
      %entries = list.set(%entries, %j, list.get(%entries, %j - 1))
      %j = %j - 1
    }
    %entries = list.set(%entries, %j, %key)
    %idx = %idx + 1
  }

  return @FrequencySummary {
    entries: %entries,
    total_words: %total_words,
    unique_words: %unique_words
  }
}
