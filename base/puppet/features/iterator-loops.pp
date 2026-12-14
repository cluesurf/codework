$words = ['ant', 'bear', 'cat']
$total_length = $words.reduce(0) |$sum, $word| {
  $sum + $word.length
}

notice($total_length)
