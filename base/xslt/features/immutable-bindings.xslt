<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs">
  <xsl:output method="text" encoding="UTF-8"/>

  <!-- XSLT bindings have no reassignment operator; a duplicate global declaration raises XTSE0630. -->
  <xsl:variable name="port" as="xs:integer" select="8080"/>

  <xsl:template name="xsl:initial-template">
    <xsl:variable name="next-port" as="xs:integer" select="$port + 1"/>
    <xsl:value-of select="$next-port"/>
  </xsl:template>
</xsl:stylesheet>
