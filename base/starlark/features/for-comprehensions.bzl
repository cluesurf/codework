def even_sum_pairs(xs, ys):
    return [(x, y) for x in xs for y in ys if (x + y) % 2 == 0]

print(even_sum_pairs([1, 2, 3], [10, 20]))  # [(2, 10), (2, 20)]
