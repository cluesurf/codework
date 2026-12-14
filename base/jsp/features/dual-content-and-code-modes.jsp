<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String[] items = {"Ada", "Lin"};
%>
<!DOCTYPE html>
<html>
<body>
  <h1>Members</h1>
  <ul>
    <% for (String item : items) { %>
      <li><%= item %></li>
    <% } %>
  </ul>
</body>
</html>
