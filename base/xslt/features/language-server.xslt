<?xml version="1.0" encoding="UTF-8"?>
<!-- xslt-lsp provides hover signature (name as xs:string) as xs:string
     and go-to-definition for local:greet across imported stylesheets. -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:local="http://example.com/local"
  exclude-result-prefixes="xs local">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:function name="local:greet" as="xs:string">
    <xsl:param name="name" as="xs:string"/>
    <xsl:sequence select="'Hello, ' || $name || '!'"/>
  </xsl:function>

  <xsl:template name="xsl:initial-template">
    <xsl:value-of select="local:greet('Ada')"/>
  </xsl:template>
</xsl:stylesheet>
