/ Signal an exception with `'` and catch it dynamically via protected `@`.
parsePositive:{[text]
  number:`I$text
  $[(number~0N)|number<=0; '"non-positive"; number]}

safePositive:{[text]
  @[parsePositive; text; {0}]}

safePositive "12"   / 12
safePositive "-4"   / 0
