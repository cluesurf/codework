spec "branch-coverage" {
  version "0.1.0"
}

use "@specforge/governance"

behavior classify "Classify integer sign across positive and negative branches" {
  status   verified
  contract "Returns positive when n > 0 and negative when n < 0"

  verify unit "positive branch hit count == 1"
}

invariant verification_coverage "Highlight behaviors missing negative-branch test obligations" {
  status   draft
  enforced [classify]
  rule     "every branch of classify has at least one verify obligation"
}
