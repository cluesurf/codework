class csv:
    @staticmethod
    def format(values):
        return ",".join(values)


class tsv:
    @staticmethod
    def format(values):
        return "\t".join(values)


def main():
    print(csv.format(["a", "b"]))
    print(tsv.format(["a", "b"]))


if __name__ == "__main__":
    main()
