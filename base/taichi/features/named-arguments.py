import taichi as ti

ti.init(arch=ti.cpu)

def connect(host: str, port: int, tls: bool) -> str:
    scheme = "https" if tls else "http"
    return f"{scheme}://{host}:{port}"

url = connect(tls=True, port=443, host="example.com")
print(url)
