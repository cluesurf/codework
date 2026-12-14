<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:variable name="base" as="xs:integer" select="10"/>

  <xsl:function name="local:add-base" as="xs:integer">
    <xsl:param name="value" as="xs:integer"/>
    <xsl:sequence select="$value + $base"/>
  </xsl:function>

  <xsl:function name="local:caller" as="xs:integer">
    <xsl:variable name="base" as="xs:integer" select="100"/>
    <xsl:sequence select="local:add-base(5)"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:caller()"/>
  </xsl:template>
</xsl:stylesheet>
