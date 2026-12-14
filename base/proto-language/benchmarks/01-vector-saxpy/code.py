# Authored from upstream Proto Language documentation awaiting maintainer execution verification.
# Vector SAXPY kernel y[i] = alpha * x[i] + y[i] with bounds guard for sequence score updates.

from proto_language.core import Construct, Segment


def vector_saxpy(alpha: float, input_x: list[float], output_y: list[float]) -> list[float]:
    count = min(len(input_x), len(output_y))
    for index in range(count):
        output_y[index] = alpha * input_x[index] + output_y[index]
    return output_y


def build_score_segment(length: int) -> Construct:
    segment = Segment(length=max(1, length), sequence_type="dna")
    return Construct([segment])
