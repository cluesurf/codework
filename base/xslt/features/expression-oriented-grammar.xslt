<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:parity" as="xs:string">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:variable name="label" as="xs:string"
      select="if ($number mod 2 eq 0) then 'even' else 'odd'"/>
    <xsl:sequence select="$label"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:parity(4), local:parity(7))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
