# Starlark exposes no filesystem, clock, or environment primitives in pure modules.
def normalize_name(text):
    return text.strip().lower()

print(normalize_name(" Ada "))  # ada
