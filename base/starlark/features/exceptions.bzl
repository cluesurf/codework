# Starlark signals fatal evaluation errors with fail(...) and omits try/except so
# build evaluation stays deterministic; callers validate inputs before delegating.
def parse_positive(text):
    if not text or not text.isdigit():
        fail("expected a positive integer, got: " + repr(text))
    value = int(text)
    if value <= 0:
        fail("value must be positive, got: " + str(value))
    return value

def safe_positive(text):
    if text and text.isdigit() and int(text) > 0:
        return parse_positive(text)
    return 0

print(safe_positive("12"))  # 12
print(safe_positive("-4"))  # 0
