<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:compute-net-total" as="xs:integer">
    <xsl:param name="gross-amount" as="xs:integer"/>
    <xsl:param name="discount-amount" as="xs:integer"/>
    <xsl:sequence select="$gross-amount - $discount-amount"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:compute-net-total(100, 15), local:compute-net-total(40, 0))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
