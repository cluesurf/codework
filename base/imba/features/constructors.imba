class Rectangle
	def constructor width, height
		if width <= 0 || height <= 0
			throw new Error("dimensions must be positive")
		self.width = width
		self.height = height
		self.area = width * height

const rect = new Rectangle(3, 6)
console.log(rect.width, rect.height, rect.area)
