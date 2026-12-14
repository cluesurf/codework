import taichi as ti

ti.init(arch=ti.cpu)

class csv:
    @staticmethod
    def format(x: str) -> str:
        return f"{x},"

class tsv:
    @staticmethod
    def format(x: str) -> str:
        return f"{x}\t"

print(csv.format("alpha"))
print(tsv.format("alpha"))
