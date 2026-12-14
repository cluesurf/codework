<?xml version="1.0" encoding="UTF-8"?>
<!-- Compile to a portable Stylesheet Export File and execute on the Saxon managed VM:
     saxon -xsl:hello.xslt -export:hello.sef.xml
     saxon -sef:hello.sef.xml -it -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:text>Hello, Ada!&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>
