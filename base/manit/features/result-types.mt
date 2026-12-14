use std::fmt;

fn parse_port(text: str) -> Result<int, str> {
    match fmt::parse_int(text) {
        Ok(port) => {
            if port >= 1 && port <= 65535 {
                return Ok(port);
            }
            return Err("port out of range");
        }
        Unknown(msg) => { return Err(msg); }
        Err(err) => { return Err(err); }
    }
}
