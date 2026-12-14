<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:array="http://www.w3.org/2005/xpath-functions/array"
  exclude-result-prefixes="xs array">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="primes" as="array(xs:integer)" select="[2, 3, 5, 7, 11]"/>
    <xsl:variable name="count" as="xs:integer" select="array:size($primes)"/>
    <xsl:value-of select="($count, $primes(1), $primes($count))" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
