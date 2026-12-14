<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:array="http://www.w3.org/2005/xpath-functions/array"
  exclude-result-prefixes="xs array">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="matrix" as="array(array(xs:integer))" select="[[1, 2, 3], [4, 5, 6]]"/>
    <xsl:variable name="add" select="function($left, $right) { $left + $right }"/>
    <xsl:variable name="row-sums" as="array(xs:integer)"
      select="array:for-each($matrix, function($row) { array:fold-left($row, 0, $add) })"/>
    <xsl:variable name="total" as="xs:integer" select="array:fold-left($row-sums, 0, $add)"/>
    <xsl:value-of select="(string-join($row-sums?* ! string(.), ','), $total)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
