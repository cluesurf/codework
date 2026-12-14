class Rectangle
  constructor: (@width, @height) ->
    throw new RangeError "dimensions must be positive" unless @width > 0 and @height > 0
    @area = @width * @height

rect = new Rectangle 3, 6
console.log rect.area
