from dataclasses import dataclass


@dataclass(frozen=True)
class Vec2:
    x: int
    y: int

    def __add__(self, other: "Vec2") -> "Vec2":
        return Vec2(self.x + other.x, self.y + other.y)


print(Vec2(1, 2) + Vec2(3, 4))
