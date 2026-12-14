# Python modules and class scopes qualify identically named symbols.
class csv:
    @staticmethod
    def format(values: list[str]) -> str:
        return ",".join(values)


class tsv:
    @staticmethod
    def format(values: list[str]) -> str:
        return "\t".join(values)


def main() -> None:
    print(csv.format(["a", "b"]))
    print(tsv.format(["a", "b"]))


if __name__ == "__main__":
    main()
