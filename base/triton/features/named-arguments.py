import triton
import triton.language as tl

def connect(host: str, port: int, tls: bool) -> str:
    scheme = "https" if tls else "http"
    return f"{scheme}://{host}:{port}"

url = connect(tls=True, port=443, host="example.com")
