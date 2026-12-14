mixin TimestampedMixin:
    tag = lambda text: str -> str {
        "[2026] ${text}"
    }

schema Note:
    mixin [TimestampedMixin]
    body: str = ""

schema Alert:
    mixin [TimestampedMixin]
    severity: str = "warn"

assert Note {}.tag("hello") == "[2026] hello"
assert Alert {}.tag("disk") == "[2026] disk"
