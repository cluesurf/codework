<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  interface Greeter {
    String greet(String name);
  }
  static class FriendlyGreeter implements Greeter {
    public String greet(String name) {
      return "Hello, " + name + "!";
    }
  }
%>
<%
  Greeter greeter = new FriendlyGreeter();
%>
<%= greeter.greet("Ada") %>
