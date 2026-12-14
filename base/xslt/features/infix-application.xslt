<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:divides" as="xs:boolean">
    <xsl:param name="divisor" as="xs:integer"/>
    <xsl:param name="dividend" as="xs:integer"/>
    <xsl:sequence select="$dividend mod $divisor eq 0"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(3 => local:divides(12), 5 => local:divides(12))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
