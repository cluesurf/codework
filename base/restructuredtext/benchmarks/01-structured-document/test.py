import os
import sys
from docutils.core import publish_string


def main() -> None:
    code_path = sys.argv[1]
    build_directory = sys.argv[2] if len(sys.argv) > 2 else None

    with open(code_path, "r", encoding="utf-8") as handle:
        source = handle.read()

    html_bytes = publish_string(
        source=source,
        writer_name="html5",
        settings_overrides={
            "halt_level": 3,
            "report_level": 3,
            "math_output": "mathml",
        },
    )
    rendered_html = html_bytes.decode("utf-8")

    if build_directory:
        os.makedirs(build_directory, exist_ok=True)
        with open(os.path.join(build_directory, "output.html"), "w", encoding="utf-8") as output_handle:
            output_handle.write(rendered_html)

    assert "Prime Sieve Summary" in rendered_html, "missing heading"
    assert "2 &lt;= n &lt; 1000000 &amp; limit &gt; 1." in rendered_html, "missing escaped bounds"
    assert "benchmark-table" in rendered_html, "missing benchmark table"
    assert "3,369" in rendered_html and "84,210" in rendered_html, "missing numeric values"
    assert "mark_multiples" in rendered_html, "missing code block"
    assert "T(n)" in rendered_html or "<math" in rendered_html, "missing math block"

    print("pass")


if __name__ == "__main__":
    main()
