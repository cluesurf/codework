<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:positive-ratio" as="xs:decimal">
    <xsl:param name="numerator" as="xs:decimal"/>
    <xsl:param name="denominator" as="xs:decimal"/>
    <xsl:assert test="$denominator gt 0">denominator must be positive</xsl:assert>
    <xsl:sequence select="$numerator div $denominator"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <!-- Calling local:positive-ratio(10, 0) fails with assertion error XTMM9001. -->
    <xsl:value-of select="local:positive-ratio(10, 2)"/>
  </xsl:template>
</xsl:stylesheet>
