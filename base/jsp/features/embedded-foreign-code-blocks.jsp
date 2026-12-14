<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%!
  int addFast(int a, int b) {
    return a + b;
  }
%>
<!DOCTYPE html>
<html>
<body>
  <p>Sum: <%= addFast(7, 5) %></p>
</body>
</html>
