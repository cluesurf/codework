<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:map="http://www.w3.org/2005/xpath-functions/map"
  exclude-result-prefixes="xs map">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="scores" as="map(xs:string, xs:integer)"
      select="map { 'ada': 95, 'lin': 88, 'sam': 91 }"/>
    <xsl:variable name="updated" as="map(xs:string, xs:integer)"
      select="map:put($scores, 'lin', 92)"/>
    <xsl:value-of select="($updated('lin'), $updated('ada'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
