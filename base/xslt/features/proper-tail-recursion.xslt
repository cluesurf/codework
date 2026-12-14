<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:sum-to" as="xs:integer">
    <xsl:param name="number" as="xs:integer"/>
    <xsl:param name="accumulator" as="xs:integer"/>
    <xsl:sequence select="if ($number le 0) then $accumulator else local:sum-to($number - 1, $accumulator + $number)"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:sum-to(100000, 0)"/>
  </xsl:template>
</xsl:stylesheet>
