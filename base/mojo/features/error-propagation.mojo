from std.collections import List


@fieldwise_init
struct PortError(Copyable, Writable):
    var reason: String

    fn write_to(self, mut writer: Some[Writer]):
        writer.write(self.reason)


fn parse_port(raw: String) raises PortError -> Int:
    try:
        return atol(raw)
    except:
        raise PortError("invalid port")


fn check_privileged(port: Int) raises PortError -> Int:
    if port < 1024:
        raise PortError("privileged port")
    return port


fn open_port(raw: String) raises PortError -> Int:
    return check_privileged(parse_port(raw))


fn main():
    var inputs: List[String] = ["8080", "80"]
    for raw in inputs:
        try:
            print(open_port(raw))
        except error:
            print(error)
