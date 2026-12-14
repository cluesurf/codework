<%-- Hovering greet(name) in Eclipse JDT/WTP LSP reports String greet(String) and exact span --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
  String greet(String name) {
    return "Hello, " + name + "!";
  }
%>
<p><%= greet("Ada") %></p>
