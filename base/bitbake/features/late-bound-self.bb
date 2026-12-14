# Deferred '=' expansion resolves ${HOST} against the final overridden recipe
HOST ?= "dev.local"
SERVICE_URL = "https://${HOST}"

# Extending layer (such as a .bbappend) overrides HOST without redefining SERVICE_URL
HOST = "prod.example"

python do_check_composed_url() {
    composed_url = d.getVar("SERVICE_URL")
    assert composed_url == "https://prod.example"
    bb.note(f"composed url: {composed_url}")
}
addtask check_composed_url
