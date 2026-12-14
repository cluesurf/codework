<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  double circleArea(double radius) {
    return 3.141592653589793 * radius * radius;
  }
%>
<%
  double area = circleArea(2.5);
  double posInf = 1.0 / 0.0;
  double nanVal = 0.0 / 0.0;
%>
area=<%= area %> inf=<%= posInf %> nanNotEqual=<%= (nanVal != nanVal) %>
