; In NetLogo, ^ is left-associative so explicit parentheses group right-to-left.
to-report inspect-powers
  let right-grouped 2 ^ (3 ^ 2)
  let left-default 2 ^ 3 ^ 2
  let neg-base (-2) ^ 2
  let neg-result (- (2 ^ 2))
  report (list right-grouped left-default neg-base neg-result)
end
