<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  static class CsvNamespace {
    static String format(String[] cols) {
      return String.join(",", cols);
    }
  }
  static class TsvNamespace {
    static String format(String[] cols) {
      return String.join("\t", cols);
    }
  }
%>
<%
  String[] row = {"Ada", "42"};
%>
csv=<%= CsvNamespace.format(row) %>
tsv=<%= TsvNamespace.format(row) %>
