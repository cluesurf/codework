import "array"
import "dict"

ports = ["http": 80, "https": 443, "ssh": 22]
httpsPort = dict.get(dict: ports, key: "https", default: 0)

array.from(rows: [{ httpsPort: httpsPort }]) |> yield(name: "ports")
