class Rectangle
  new: (@width, @height) =>
    assert @width > 0 and @height > 0, "dimensions must be positive"
    @area = @width * @height

rect = Rectangle 3, 6
print rect.width, rect.height, rect.area
ok = pcall -> Rectangle -1, 4
print ok
