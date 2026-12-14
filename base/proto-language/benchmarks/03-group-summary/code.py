# Authored from upstream Proto Language documentation awaiting maintainer execution verification.
# Group summary statistics (count, mean, median, sample standard deviation) for candidate scores.

import math
from proto_language.core import Construct, Segment


def group_summary(observations: list[tuple[str, float]]) -> list[dict[str, object]]:
    grouped: dict[str, list[float]] = {}
    for category, value in observations:
        grouped.setdefault(category, []).append(float(value))

    rows: list[dict[str, object]] = []
    for category in sorted(grouped.keys()):
        values = sorted(grouped[category])
        count = len(values)
        mean_value = sum(values) / count
        mid = count // 2
        if count % 2 == 1:
            median_value = values[mid]
        else:
            median_value = 0.5 * (values[mid - 1] + values[mid])

        if count <= 1:
            stddev_value = 0.0
        else:
            variance = sum((v - mean_value) ** 2 for v in values) / (count - 1)
            stddev_value = math.sqrt(variance)

        rows.append(
            {
                "category": category,
                "count": count,
                "mean": mean_value,
                "median": median_value,
                "stddev": stddev_value,
            }
        )

    return rows


def build_cohort_construct(group_count: int) -> Construct:
    segments = [Segment(length=24, sequence_type="dna") for _ in range(max(1, group_count))]
    return Construct(segments)
