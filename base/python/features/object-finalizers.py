import gc
import weakref

cleanup_log: list[str] = []


class ResourceHandle:
    def __init__(self, label: str) -> None:
        self.label = label


handle: ResourceHandle | None = ResourceHandle("socket")
weakref.finalize(handle, cleanup_log.append, "released")
handle = None
gc.collect()
print(cleanup_log)
