def blur_x_row(image: list[list[float]], y: int) -> list[float]:
    row = image[y]
    width = len(row)
    return [
        (row[x - 1] + row[x] + row[x + 1]) / 3.0 if 0 < x < width - 1 else row[x]
        for x in range(width)
    ]


def blur_y_compute_at_row(image: list[list[float]]) -> tuple[list[list[float]], int]:
    height, width = len(image), len(image[0])
    ring: list[list[float]] = [blur_x_row(image, 0), blur_x_row(image, 1), []]
    output: list[list[float]] = [[0.0] * width for _ in range(height)]
    for y in range(1, height - 1):
        ring[(y + 1) % 3] = blur_x_row(image, y + 1)
        for x in range(1, width - 1):
            output[y][x] = (ring[(y - 1) % 3][x] + ring[y % 3][x] + ring[(y + 1) % 3][x]) / 3.0
    return (output, len(ring))


grid = [[9.0] * 5 for _ in range(5)]
blurred, peak_rows = blur_y_compute_at_row(grid)
assert blurred[2][2] == 9.0 and peak_rows == 3
print(blurred[2][2], peak_rows)
