<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="ports" as="map(xs:string, xs:integer)"
      select="map { 'http': 80, 'https': 443, 'ssh': 22 }"/>
    <xsl:value-of select="($ports('https'), $ports('ssh'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
