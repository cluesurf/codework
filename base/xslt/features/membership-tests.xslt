<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:is-allowed-role" as="xs:boolean">
    <xsl:param name="role" as="xs:string"/>
    <xsl:sequence select="$role = ('admin', 'editor', 'viewer')"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="(local:is-allowed-role('editor'), local:is-allowed-role('guest'))" separator="&#10;"/>
  </xsl:template>
</xsl:stylesheet>
