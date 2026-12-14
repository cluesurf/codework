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
        },
    )
    rendered_html = html_bytes.decode("utf-8")

    if build_directory:
        os.makedirs(build_directory, exist_ok=True)
        with open(os.path.join(build_directory, "output.html"), "w", encoding="utf-8") as output_handle:
            output_handle.write(rendered_html)

    assert "status-badge status-pass" in rendered_html, "missing pass status role"
    assert "status-badge status-fail" in rendered_html, "missing fail status role"
    assert "status-badge status-empty" in rendered_html, "missing empty status role"
    assert "state-populated" in rendered_html, "missing populated container"
    assert "state-empty" in rendered_html, "missing empty container"
    assert "No benchmark runs recorded" in rendered_html, "missing empty message"
    assert "--surface-background" in rendered_html, "missing theme token table"

    print("pass")


if __name__ == "__main__":
    main()
