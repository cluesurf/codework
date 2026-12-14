meta:
  id: service_ports
  endian: le
seq:
  - { id: service_name, type: strz, encoding: UTF-8 }
  - id: endpoint
    type:
      switch-on: service_name
      cases:
        '"http"': http_port
        '"https"': https_port
        '"ssh"': ssh_port
types:
  http_port: { instances: { port: { value: 80 } } }
  https_port: { instances: { port: { value: 443 } } }
  ssh_port: { instances: { port: { value: 22 } } }
