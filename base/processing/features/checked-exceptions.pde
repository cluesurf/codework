import java.io.IOException;

int readPort(String text) throws IOException {
  int port = Integer.parseInt(text);
  if (port < 1 || port > 65535) {
    throw new IOException("Invalid port: " + text);
  }
  return port;
}

int loadPortOrDefault(String text) {
  try {
    return readPort(text);
  } catch (IOException error) {
    return 8080;
  }
}
