# Class and module namespaces qualify identically named functions without ambiguity.
class csv:
    @staticmethod
    def format(values):
        return ",".join(values)


class tsv:
    @staticmethod
    def format(values):
        return "\t".join(values)


def main():
    assert csv.format(["a", "b"]) == "a,b"
    assert tsv.format(["a", "b"]) == "a\tb"
    print(csv.format(["a", "b"]))
    print(tsv.format(["a", "b"]))


main()
