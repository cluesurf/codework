class LinearScale:
    def __init__(self, factor, offset):
        self.factor = factor
        self.offset = offset

    def __call__(self, value):
        return self.factor * value + self.offset


scale = LinearScale(3, 2)
print(scale(5))
print(scale(0))
