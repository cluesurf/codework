def solve_linear_objective() -> tuple[int, int, int]:
    domain = range(0, 11)
    feasible = [
        (x, y)
        for x in domain
        for y in domain
        if x + 2 * y >= 10
    ]
    best_x, best_y = min(feasible, key=lambda pair: 3 * pair[0] + 4 * pair[1])
    objective = 3 * best_x + 4 * best_y
    return (best_x, best_y, objective)


x, y, objective = solve_linear_objective()
assert (x, y, objective) == (0, 5, 20)
print(f"x = {x}, y = {y}, objective = {objective}")
