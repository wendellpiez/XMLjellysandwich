<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="3.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xpath-default-namespace="http://www.tei-c.org/ns/1.0"
  xmlns="http://www.tei-c.org/ns/1.0">
  
    <xsl:mode on-no-match="shallow-copy"/>
  
    <xsl:template match="bibl/text()[matches(string(),'^\s*(Il|Od)') ]">
      <xsl:analyze-string select="." regex="\s*\d.*$">
        <xsl:matching-substring>
          <xsl:value-of select="."/>
        </xsl:matching-substring>
        <xsl:non-matching-substring expand-text="true">
          <title>{ . }</title>
        </xsl:non-matching-substring>
      </xsl:analyze-string>
    </xsl:template>
  
</xsl:stylesheet>