<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:format-row" as="xs:string" expand-text="yes">
    <xsl:param name="label" as="xs:string"/>
    <xsl:param name="value" as="xs:decimal"/>
    <xsl:variable name="row" as="xs:string">{substring($label || '      ', 1, 6)}={format-number($value, '0.00')}</xsl:variable>
    <xsl:sequence select="$row"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:format-row('pi', 3.14159), local:format-row('e', 2.71828))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
