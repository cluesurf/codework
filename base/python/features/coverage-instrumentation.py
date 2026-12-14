# Record line and branch coverage:
# coverage run --branch -m unittest test_classify.py && coverage report -m
import unittest


def classify(n: int) -> str:
    if n >= 0:
        return "positive"
    return "negative"


class ClassifyTests(unittest.TestCase):
    def test_positive_branch(self) -> None:
        self.assertEqual(classify(5), "positive")


if __name__ == "__main__":
    unittest.main()
