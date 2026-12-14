type
  Tag = enum
    tagRed = "red"
    tagBlue = "blue"
    tagGreen = "green"

proc uniqueTagCount(): int =
  let tags = {tagRed, tagBlue, tagRed, tagGreen}
  tags.card

echo uniqueTagCount()
