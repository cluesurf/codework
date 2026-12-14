<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:add-ten-locally" as="xs:integer">
    <xsl:param name="amount" as="xs:integer"/>
    <xsl:variable name="amount" as="xs:integer" select="$amount + 10"/>
    <xsl:sequence select="$amount"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="price" as="xs:integer" select="50"/>
    <xsl:variable name="adjusted" as="xs:integer" select="local:add-ten-locally($price)"/>
    <xsl:value-of select="($adjusted, $price)" separator=", "/>
  </xsl:template>
</xsl:stylesheet>
