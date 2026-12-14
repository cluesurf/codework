version 1.1

workflow first_or_default {
  Array[Int] nums = [10, 20]
  Array[String] empty_words = []

  Int? first_num = if length(nums) > 0 then nums[0] else None
  String? first_word = if length(empty_words) > 0 then empty_words[0] else None

  output {
    Int num_result = select_first([first_num, 0])
    String word_result = select_first([first_word, "none"])
  }
}
