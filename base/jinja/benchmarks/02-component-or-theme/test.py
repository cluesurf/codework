import sys
from jinja2 import Environment


def main() -> None:
    code_path = sys.argv[1]
    with open(code_path, "r", encoding="utf-8") as handle:
        source = handle.read()

    environment = Environment(autoescape=True)
    template = environment.from_string(source)

    empty_html = template.render(runs=[], theme="dark")
    assert 'data-theme="dark"' in empty_html, "missing dark theme"
    assert 'data-state="empty"' in empty_html, "missing empty state"
    assert "No benchmark runs recorded" in empty_html, "missing empty text"
    assert 'data-status="empty"' in empty_html, "missing empty status badge"

    populated_html = template.render(
        runs=[
            {"language": "Rust", "median_microseconds": 3369, "status": "pass"},
            {"language": "Python", "median_microseconds": 84210, "status": "fail"},
        ],
        theme="light",
    )
    assert 'data-state="populated"' in populated_html, "missing populated state"
    assert 'data-status="pass"' in populated_html, "missing pass status badge"
    assert 'data-status="fail"' in populated_html, "missing fail status badge"
    assert "3,369 us" in populated_html, "missing formatted timing"

    print("pass")


if __name__ == "__main__":
    main()
