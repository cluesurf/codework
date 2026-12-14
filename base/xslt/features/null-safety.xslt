<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:find-city" as="xs:string?">
    <xsl:param name="code" as="xs:string"/>
    <xsl:sequence select="if ($code eq 'BKY') then 'Berkeley' else ()"/>
  </xsl:function>

  <xsl:function name="local:city-or-unknown" as="xs:string">
    <xsl:param name="code" as="xs:string"/>
    <xsl:variable name="found" as="xs:string?" select="local:find-city($code)"/>
    <xsl:sequence select="if (exists($found)) then $found else 'unknown'"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:city-or-unknown('BKY'), local:city-or-unknown('ZZZ'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
