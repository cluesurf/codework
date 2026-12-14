from dataclasses import dataclass


@dataclass(frozen=True)
class Route:
    path: str

    def __call__[Target](self, target: Target) -> Target:
        setattr(target, "__route__", self)
        return target


def get_annotation(target: object, kind: type[Route]) -> Route:
    metadata = getattr(target, "__route__", None)
    if not isinstance(metadata, kind):
        raise LookupError(f"missing {kind.__name__} annotation")
    return metadata


@Route("/health")
def health_check() -> str:
    return "ok"


print(get_annotation(health_check, Route).path)
