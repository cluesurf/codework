# Minimal Knuckledragger/Python project manifest (pyproject.toml) built with `python -m build`.
PYPROJECT_MANIFEST = """[project]
name = "hello-demo"
version = "0.1.0"
dependencies = ["knuckledragger"]
"""

assert 'name = "hello-demo"' in PYPROJECT_MANIFEST
assert "knuckledragger" in PYPROJECT_MANIFEST
