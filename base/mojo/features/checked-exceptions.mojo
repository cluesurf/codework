@fieldwise_init
struct PortFormatError(Copyable, Writable):
    var raw: String

    fn write_to(self, mut writer: Some[Writer]):
        writer.write("invalid port: ", self.raw)


fn read_port(text: String) raises PortFormatError -> Int:
    try:
        return atol(text)
    except:
        raise PortFormatError(text)


fn main():
    # Callers of a `raises` fn must handle or redeclare the exception.
    try:
        print(read_port("8080"))
        print(read_port("bad"))
    except error:
        print(error)
