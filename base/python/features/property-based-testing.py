# Run with Hypothesis (automatic shrinking over 100 generated inputs):
# pytest --hypothesis-show-statistics test_reverse.py
from hypothesis import given, settings, strategies


@settings(max_examples=100)
@given(strategies.lists(strategies.integers()))
def test_reverse_involutive(items: list[int]) -> None:
    assert list(reversed(list(reversed(items)))) == items


if __name__ == "__main__":
    test_reverse_involutive()
    print("100/100 passed")
