<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:circle-area" as="xs:decimal">
    <xsl:param name="radius" as="xs:decimal"/>
    <xsl:variable name="π" as="xs:decimal" select="3.14159"/>
    <xsl:variable name="δ" as="xs:decimal" select="$radius * $radius"/>
    <xsl:sequence select="$π * $δ"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:circle-area(2), local:circle-area(1))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
