// Key-value record type and readonly maplike interface for port mappings
typedef record<DOMString, unsigned short> PortMap;

[Exposed=(Window, Worker)]
interface ServicePorts {
  readonly maplike<DOMString, unsigned short>;
  unsigned short? lookup(PortMap ports, DOMString protocol);
};
