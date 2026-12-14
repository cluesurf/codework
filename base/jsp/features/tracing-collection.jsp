<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%!
  static class Node {
    String label;
    Node next;
    Node(String label) { this.label = label; }
  }
%>
<%
  Node head = new Node("head");
  head.next = new Node("middle");
  head.next.next = new Node("tail");
  Node orphanA = new Node("a");
  Node orphanB = new Node("b");
  orphanA.next = orphanB;
  orphanB.next = orphanA;
  orphanA = null;
  orphanB = null;
  System.gc();
%>
<%= head.label %> -> <%= head.next.label %> -> <%= head.next.next.label %>
