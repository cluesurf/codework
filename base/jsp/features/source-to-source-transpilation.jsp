<%-- Compiled by Jasper into a Java Servlet source file (.java) --%>
<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  String greet(String name) {
    return "Hello, " + name + "!";
  }
%>
<%= greet("Ada") %>
