<%@ page contentType="text/plain;charset=UTF-8" language="java" import="java.util.List" %>
<%
  List<String> words = List.of("ant", "bear", "cat");
  int totalLength = 0;
  for (String word : words) {
    totalLength += word.length();
  }
%>
<%= totalLength %>
