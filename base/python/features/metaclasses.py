registry: list[str] = []


class RegistryMeta(type):
    def __new__(
        mcs,
        name: str,
        bases: tuple[type, ...],
        namespace: dict[str, object],
    ):
        cls = super().__new__(mcs, name, bases, namespace)
        registry.append(name)
        return cls


class PluginA(metaclass=RegistryMeta):
    kind = "alpha"


class PluginB(metaclass=RegistryMeta):
    kind = "beta"


print(registry)
