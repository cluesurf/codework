<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:array="http://www.w3.org/2005/xpath-functions/array"
  exclude-result-prefixes="xs array">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- XSLT marks variable references with $ and attribute nodes with @ -->
  <xsl:template name="xsl:initial-template">
    <xsl:variable name="count" as="xs:integer" select="2"/>
    <xsl:variable name="scores" as="array(xs:integer)" select="[10, 20]"/>
    <xsl:variable name="meta">
      <meta active="1"/>
    </xsl:variable>
    <xsl:variable name="total" as="xs:integer"
      select="if (xs:integer($meta/meta/@active) eq 1) then $count + array:size($scores) else 0"/>
    <xsl:value-of select="$total"/>
  </xsl:template>
</xsl:stylesheet>
