<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.io.IOException" %>
<%!
  int readPort(String text) throws IOException {
    int port = Integer.parseInt(text);
    if (port < 1 || port > 65535) {
      throw new IOException("Port out of range: " + port);
    }
    return port;
  }
%>
<%
  int resolvedPort;
  try {
    resolvedPort = readPort("8080");
  } catch (IOException error) {
    resolvedPort = 80;
  }
%>
<%= resolvedPort %>
