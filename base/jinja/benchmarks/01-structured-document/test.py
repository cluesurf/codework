import sys
from jinja2 import Environment


def main() -> None:
    code_path = sys.argv[1]
    with open(code_path, "r", encoding="utf-8") as handle:
        source = handle.read()

    environment = Environment(autoescape=True)
    template = environment.from_string(source)
    rendered_html = template.render(
        title="Prime Sieve Summary",
        constraint="Bounds: 2 <= n < 1000000 & limit > 1",
        rows=[
            {"language": "Rust", "median_microseconds": 3369, "peak_memory_kilobytes": 2976, "status": "pass"},
            {"language": "Go", "median_microseconds": 7840, "peak_memory_kilobytes": 6144, "status": "pass"},
            {"language": "Python", "median_microseconds": 84210, "peak_memory_kilobytes": 14336, "status": "pass"},
        ],
        code_snippet="for prime in range(2, limit): # prime * prime <= limit && limit > 1",
        formula="T(n) = O(n log log n)",
    )

    assert "<h1>Prime Sieve Summary</h1>" in rendered_html, "missing heading"
    assert "2 &lt;= n &lt; 1000000 &amp; limit &gt; 1" in rendered_html, "missing escaped constraint"
    assert "prime * prime &lt;= limit &amp;&amp; limit &gt; 1" in rendered_html, "missing escaped code"
    assert "3,369" in rendered_html and "84,210" in rendered_html, "missing numeric values"
    assert '<math display="block">' in rendered_html, "missing math block"

    print("pass")


if __name__ == "__main__":
    main()
