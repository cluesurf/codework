<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="slot" select="10"/>
    <xsl:variable name="sum" select="$slot + 5"/>
    <xsl:variable name="slot" select="'ten'"/>
    <xsl:variable name="length" select="string-length($slot)"/>
    <xsl:value-of select="($sum, $length)" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
