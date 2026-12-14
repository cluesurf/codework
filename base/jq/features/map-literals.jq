{ "http": 80, "https": 443, "ssh": 22 } as $ports
| $ports["https"]
