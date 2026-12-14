<%-- Canonical JSP indentation produced by Eclipse WTP / Prettier JSP formatter --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
  String greet(String name) {
    return "Hello, " + name + "!";
  }
%>
<section>
  <p><%= greet("Ada") %></p>
</section>
