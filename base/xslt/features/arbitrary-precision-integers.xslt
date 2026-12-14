<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="two-to-hundred" as="xs:integer"
      select="fold-left(1 to 100, 1, function($accumulator, $step) { $accumulator * 2 })"/>
    <xsl:variable name="factorial-thirty" as="xs:integer"
      select="fold-left(1 to 30, 1, function($accumulator, $factor) { $accumulator * $factor })"/>
    <xsl:value-of select="($two-to-hundred, $factorial-thirty)" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
