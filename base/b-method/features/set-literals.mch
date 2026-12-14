MACHINE TagSet
CONSTANTS tags, tagCount
PROPERTIES
  tags = { "red", "blue", "red", "green" } &
  tagCount = card(tags)
ASSERTIONS
  tagCount = 3
END
