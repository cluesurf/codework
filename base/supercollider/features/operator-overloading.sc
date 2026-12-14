Vec2 {
    var <x, <y;

    *new { |x, y|
        ^super.newCopyArgs(x, y)
    }

    + { |other|
        ^Vec2(x + other.x, y + other.y)
    }
}

// Usage: (Vec2(1, 2) + Vec2(3, 4)) -> Vec2(4, 6)
