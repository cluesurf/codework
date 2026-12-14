<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:active-value" as="xs:integer">
    <xsl:sequence select="
      (: outer disabled block
        (: inner disabled expression: 10 + 20 :)
        still inside outer comment :)
      42"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:active-value()"/>
  </xsl:template>
</xsl:stylesheet>
