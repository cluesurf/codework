<%-- Jasper / SpotBugs static check flags unused local 'temp' and redundant 'flag == true' --%>
<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  String checkFlag(boolean flag) {
    int temp = 5;
    if (flag == true) {
      return "enabled";
    }
    return "disabled";
  }
%>
<%= checkFlag(true) %>
