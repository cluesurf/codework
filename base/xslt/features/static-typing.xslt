<?xml version="1.0" encoding="UTF-8"?>
<!-- Schema-aware XSLT processors such as Saxon-EE statically verify declared xs:integer signatures. -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:line-total" as="xs:integer">
    <xsl:param name="unit-price" as="xs:integer"/>
    <xsl:param name="quantity" as="xs:integer"/>
    <xsl:sequence select="$unit-price * $quantity"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:line-total(15, 3)"/>
  </xsl:template>
</xsl:stylesheet>
