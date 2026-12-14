# Authored from upstream Proto Language documentation awaiting maintainer execution verification.
# Dense square f64 matrix multiplication and position-scoring matrix constraint helper.

from proto_language.core import Construct, Segment


def multiply_matrices_summary(
    matrix_a: list[list[float]],
    matrix_b: list[list[float]],
) -> dict[str, object]:
    dimension = len(matrix_a)
    product = [[0.0] * dimension for _ in range(dimension)]

    for i in range(dimension):
        row_a = matrix_a[i]
        row_c = product[i]
        for k in range(dimension):
            a_ik = row_a[k]
            row_b = matrix_b[k]
            for j in range(dimension):
                row_c[j] += a_ik * row_b[j]

    trace_value = sum(product[d][d] for d in range(dimension))
    sum_value = sum(sum(row) for row in product)
    mid = dimension // 2

    return {
        "size": dimension,
        "trace": trace_value,
        "sum": sum_value,
        "corners": [
            product[0][0],
            product[mid][mid],
            product[dimension - 1][dimension - 1],
        ],
    }


def build_scoring_construct(dimension: int) -> Construct:
    segment = Segment(length=max(1, dimension), sequence_type="protein")
    return Construct([segment])
