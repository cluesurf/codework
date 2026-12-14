<?xml version="1.0" encoding="UTF-8"?>
<!-- Run directly from source with zero prior compile or link artifacts:
     saxon -xsl:hello.xslt -it -->
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="text" encoding="UTF-8"/>

  <xsl:template name="xsl:initial-template">
    <xsl:text>Hello, Ada!&#10;</xsl:text>
  </xsl:template>
</xsl:stylesheet>
