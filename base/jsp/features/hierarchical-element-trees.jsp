<%@ page contentType="text/plain;charset=UTF-8" language="java" %>
<%@ taglib prefix="x" uri="jakarta.tags.xml" %>
<x:parse var="doc">
  <catalog version="1">
    <book id="b1">
      <title>Signals</title>
    </book>
  </catalog>
</x:parse>
id=<x:out select="$doc/catalog/book/@id" />
title=<x:out select="$doc/catalog/book/title" />
