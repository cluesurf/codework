<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:param name="target" as="xs:string" static="yes" select="'unix'"/>

  <xsl:function name="local:platform-separator" as="xs:string" use-when="$target eq 'windows'">
    <xsl:sequence select="'\'"/>
  </xsl:function>

  <xsl:function name="local:platform-separator" as="xs:string" use-when="$target eq 'unix'">
    <xsl:sequence select="'/'"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:platform-separator()"/>
  </xsl:template>
</xsl:stylesheet>
