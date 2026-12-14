<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.util.ArrayList,java.util.List" %>
<%!
  void recordSign(int n, List<String> log) {
    if (n > 0) {
      log.add("pos");
    } else if (n == 0) {
      log.add("zero");
    } else {
      log.add("neg");
    }
  }
%>
<%
  List<String> log = new ArrayList<>();
  recordSign(4, log);
  recordSign(0, log);
  recordSign(-2, log);
%>
<%= log %>
